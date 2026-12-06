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
	  $ca['line']= $l;
	  $ca['code']= $code;
	  $ca['size']= 1;
	  $ca['tick']= 1;
	  $ca['amod']= 'none';
	  $w= strtok(" \t,=");
	  while ($w != '')
	  {
	    //echo "; {$li}.  word=$w\n";
	    if (is_numeric($w))
	    {
	      if ($f)
	      {
		$ca['tick']= intval($w);
		$f= false;
	      }
	      else
	      {
		$ca['size']= intval($w);
	      }
	    }
	    else
	    {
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
    if ($ca['amod'] == 'none')
      $iw|= 0;
    
    else if ($ca['amod']=='imm' || $ca['amod']=='#' || $ca['amod']=='immed')
    $iw|= 1;

    else if ($ca['amod']=='abs')
    $iw|= 2;

    else if ($ca['amod']=='zp' || $ca['amod']=='z')
    $iw|= 3;

    if (($ca['code'] & 0x0f) == 0)
      echo "\n";
    printf("\t.dd\t0x%08x\t; %02x %d %d %s\n",
      $iw,
      $ca['code'],
      $ca['tick'],
      $ca['size'],
      $ca['amod']
    );
  }
  echo "\n\t.ends\n";
?>
