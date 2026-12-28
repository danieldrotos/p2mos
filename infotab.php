<?php
  $info= array();
  
  //$src= file_get_contents("infotab.txt");
  //$lines= preg_split("/\r\n|\n\r|\r/", $src);
  $lines = file('infotab.txt', FILE_IGNORE_NEW_LINES);
  $nuof_lines= count($lines);
  //echo "; $nuof_lines lines\n";
  
  for ($li= 0; $li < $nuof_lines; $li++)
  {
    $l= trim($lines[$li]);
    $l2= $l;
    //echo "; {$li}. l=$l\n";
    $w= strtok($l2, " \t,=");
    $f= true;
    if ($w!='')
    {
      //echo "; {$li}. first word=$w\n";
      if (ctype_xdigit($w))
      {
	$code= intval($w, 16);
	if ($code >= 0 && $code <= 255)
	{
	  $ca= array();
	  $ca['mnem']= '';
	  $ca['line']= $l;
	  $ca['code']= $code;
	  $ca['size']= 1;
	  $ca['tick']= 1;
	  $ca['amod']= 'inv';
	  $w= strtok(" \t,=");
	  $wnr= 0;
	  while ($w != '')
	  {
	    //echo "; {$li}.  word=$w\n";
	    $wnr++;
	    if (is_numeric($w))
	    {
	      if ($f)
	      {
		$ca['tick']= intval($w);
		$f= false;
		if ($ca['amod']=='inv')
		  $ca['amod']= 'none';
	      }
	      else
	      {
		$ca['size']= intval($w);
	      }
	    }
	    else
	    {
	      $c= $w[0];
	      if (ctype_upper($c))
		$ca['mnem']= $w;
	      else
		$ca['amod']= $w;
	    }
	    $w= strtok(" \t,=");
	  }
	  $info[$code]= $ca;
	}
      }
      else
	echo "$l non-numeric\n";
    }
  }

  echo "\t.seg\tinfotab_segment\n\n";
  echo "infotab::";
  for ($c= 0; $c <= 255; $c++)
  {
    if (!isset($info[$c]))
    {
      echo "; $c missing\n";
      continue;
    }	
    $ca= $info[$c];
    //printf("; %s\n", $ca['line']);
    $iw= 0;
    $iw|= $ca['tick']<<16;
    $iw|= $ca['size']<<8;
    if ($ca['amod'] == 'inv')
      $iw|= 0;

    else if ($ca['amod']=='imm' || // immediate8
      $ca['amod']=='#' ||
	$ca['amod']=='immed')
    $iw|= 1;

    else if ($ca['amod']=='abs') // absolute
    $iw|= 2;

    else if ($ca['amod']=='zp' || $ca['amod']=='z') // zero-page
    $iw|= 3;

    else if ($ca['amod']=='acc') // accumulator: no-address
    $iw|= 4;
    
    else if ($ca['amod']=='none') // implied: no-address
    $iw|= 5;

    else if ($ca['amod']=='xi') // (ind,x)
    $iw|= 6;
    
    else if ($ca['amod']=='yi') // (ind,y) --not in 6502
    $iw|= 7;
    
    else if ($ca['amod']=='ix') // (ind),x --not in 6502
    $iw|= 8;
    
    else if ($ca['amod']=='iy') // (ind),y
    $iw|= 9;
    
    else if ($ca['amod']=='zx') // zp,x
    $iw|= 10;
    
    else if ($ca['amod']=='zy') // zp,y
    $iw|= 11;
    
    else if ($ca['amod']=='absx') // abs,x
    $iw|= 12;
    
    else if ($ca['amod']=='absy') // abs,y
    $iw|= 13;
    
    else if ($ca['amod']=='rel') // rel
    $iw|= 14;
    
    else if ($ca['amod']=='ind') // indirect
    $iw|= 15;
    
    if (($ca['code'] & 0x0f) == 0)
      echo "\n";
    printf("\t.dd\t0x%08x\t; %02x %d %d %s %s\n",
      $iw,
      $ca['code'],
      $ca['tick'],
      $ca['size'],
      ($ca['mnem']=='')?"   ":$ca['mnem'],
      $ca['amod']
    );
  }
  echo "\n\t.ends\n";

  echo "\n\n\n";
  echo "\t.seg\tdisasstab_segment\n\n";
  echo "disasstab::\n";
  for ($c= 0; $c <= 255; $c++)
  {
    $ca= $info[$c];
    if (!isset($info[$c]))
    {
      echo "; $c missing\n";
      continue;
    }
    if (($c > 1) && (($c % 16) == 0)) echo "\n";
    echo "\t.dd\t";
    $iw= 0;
    $s= $ca['mnem'];
    $l= strlen($s);
    if ($l>0) $iw= $iw | (ord($s[0]) << 0*8);
    if ($l>1) $iw= $iw | (ord($s[1]) << 1*8);
    if ($l>2) $iw= $iw | (ord($s[2]) << 2*8);
    if ($l>3) $iw= $iw | (ord($s[3]) << 3*8);
    printf("0x%08x", $iw);
    printf("\t; %02x %d %d %s %s\n",
      $ca['code'],
      $ca['tick'],
      $ca['size'],
      ($ca['mnem']=='')?"   ":$ca['mnem'],
      $ca['amod']
    );
  }
  echo "\n\t.ends\n";
?>
