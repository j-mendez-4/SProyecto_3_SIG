@route: url("images/grad-cap.png");

Map {
  background-color: #c5ccb8;
}



#aux{
	line-color: #8b5580;
    line-width: 2;
  line-dasharray: 5;
    polygon-fill: #e9dcce;
}

#curvas3[zoom>=12][zoom<15]{
  line-color: #b3a99e;
  line-opacity: 0.6;
}
#curvas2[zoom>=15][zoom<17]{
  line-color: #b3a99e;
  line-opacity: 0.6;
}
#curvas1[zoom>=17]{
  line-color: #b3a99e;
  line-opacity: 0.6;
}



#carreteras[type='line'][highway='trunk']{
  line-color: #000000; 
}
#carreteras[type='line'][name='Boulevard Ayarco']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Boulevard Calle 1']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Central']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Boulevard Florencia']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 1']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 2']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 3']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 4']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 5']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 6']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 8']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 10']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 12']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle 16']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Bonilla']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Alto del Carmen']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Marian Beaker']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Tacora']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle La Carpintera']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle San Vicente']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Inmaculada']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Girales']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Santiago del Monte']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle Piedra del Encanto']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida La Marina']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida Central']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 1']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 2']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 3']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 4']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 4A']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 5']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 6']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Avenida 78']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Boulevard Distrito San Juan']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Calle La Cabuya']{
  line-color: #6f6776; 
}
#carreteras[type='line'][name='Diagonal 36']{
  line-color: #6f6776; 
}
#carreteras[type='line'][highway='secondary']{
  line-color: #6f6776; 
  line-width: 1.5;
}
#rios[zoom<16][waterway='stream']{
  line-color: #416aa3;
  line-width: 0.7;
  line-dasharray: 2;
}
#rios[zoom<16][waterway='river']{
  line-color: #416aa3;
  line-width: 0.7;
}



/*===================Zoom Layers/*===================*/

/*===  Zoom 13  ===*/
[zoom > 13]{
  #carreteras[type='polygon']{
    polygon-fill: #6f6776;
    polygon-opacity: 0.2;
}

  #carreteras[type='line']{
    line-color: #6f6776;
}
  #carreteras[highway='trunk']{
    line-color: #000000;
    line-width: 1.5;
}
}



/*===  Zoom 14  ===*/
[zoom > 14]{
  
  #edificios[type='polygon']{
    polygon-fill: #93a167;
    polygon-opacity: 0.4
}
  #edificios[type='multi-polygon']{
    polygon-fill: #93a167;
    polygon-opacity: 0.4
}


  

  
}

/*===  Zoom 15  ===*/
[zoom > 15]{
  
  #rios[waterway='river']{
    line-color: #416aa3;
    line-width: 2;
    text-face-name: 'Arial Regular';
    text-size: 8;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #416aa3;
  }
  
  #rios[waterway='stream']{
    line-color: #416aa3;
    line-width: 2;
    line-dasharray: 2;
    text-face-name: 'Arial Regular';
    text-size: 8;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #416aa3;
    }
  
  #actividades[type='polygon'] {
    line-color: #9a4f50;
    line-dasharray: 5;
    line-offset: 3;
    polygon-fill: #9a4f50;
    polygon-opacity: 0.4
  }
  #actividades[type='multi-polygon'] {
    line-color: #9a4f50;
    line-dasharray: 5;
    line-offset: 3;
    polygon-fill: #9a4f50;
  }


  #carreteras[highway='trunk']{
    line-color: #000000;
    line-width: 4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
  }
  
    #carreteras_aux[type='polygon']{
    polygon-fill: #6f6776;
    polygon-opacity: 0.2;
}

  #carreteras_aux[type='line']{
    line-color: #6f6776;
}
  
  #recreacion[type='polygon']{
    polygon-fill: #557064;
    polygon-opacity: 0.4;
  }
  
}



/*===  Zoom 16  ===*/
[zoom > 16]{

  #carreteras[highway='residential']{
    line-color: #6f6776;
    line-width: 4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
  }
  #carreteras[highway='tertiary']{
    line-color: #6f6776;
    line-width: 4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
  }
  #carreteras[highway='trunk_aux']{
    line-color: #6f6776;
    line-width: 4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
  }
  
  #carreteras[highway='secondary']{
    line-color: #6f6776;
    line-width: 4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
  }

  #colegios[PROVINCIA='CARTAGO']{
    point-file: url("images/grad-cap.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE];
  }

  #gasolineras[target_NCANTON='LA UNION']{
    point-file: url("images/gas-pump-alt.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE_REC];
    text-allow-overlap: false;
  }
  
  #clinicas[target_NCANTON='LA UNION']{
    point-file: url("images/stethoscope.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE];
    text-allow-overlap: false;
  }

  #hospitales[CANTON='LA UNION']{
    point-file: url("images/hospital.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE];
    text-allow-overlap: true;
  }


  
  #escuelas[PROVINCIA='CARTAGO']{
    point-file: url("images/apple-books.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE];
    text-allow-overlap: true;
  }
  

  

  #bancos[PROVINCIA='CARTAGO']{
    point-file: url("images/hand-holding-usd.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [BANCO];
    text-allow-overlap: false;
  }
  
  #recreacion[type='polygon'][leisure='park']{
    point-file: url("images/bench-tree.png");
    point-allow-overlap: true;
  }
  
}

[zoom > 17]{
  
  #recreacion[type='polygon']{
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:interior;
    text-dy: 18;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
    text-avoid-edges: false;
    text-allow-overlap: true;
  }
  
  #actividades[amenity='fast_food']{
    point-file: url("images/cheeseburger.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-allow-overlap: true;
  }
  
  #actividades[amenity='restaurant']{
    point-file: url("images/restaurant.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-allow-overlap: true;
  }
  
  #actividades[amenity='ice_cream']{
    point-file: url("images/ice-cream.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-allow-overlap: true;
  }
  #edificios[building='commercial']{
    point-file: url("images/basket-shopping-simple.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-allow-overlap: false;
  }
  
  #edificios[building='warehouse']{
    point-file: url("images/shopping-cart.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-allow-overlap: false;
  }
}

/*===  Zoom 18  ===*/
[zoom > 18]{
  #edificios[type='polygon']{
    polygon-fill: #93a167;
    /*text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:interior;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [name];
    text-fill: #000000;
    text-avoid-edges: true;
    text-allow-overlap: false;*/
  }
  /*
  #actividades[type='polygon']{
    polygon-fill: #9a4f50;
    polygon-opacity: 0.4;
    text-face-name: 'Arial Regular';
    text-size: 10;
    text-placement:line;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [id];
    text-fill: #000000;
    text-avoid-edges: true;
    text-allow-overlap: true;
  }*/
  
  #gasolineras[target_NCANTON='LA UNION']{
    point-file: url("images/gas-pump-alt.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Regular';
    text-placement: point;
    text-dy: 18;
    text-size: 8;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE_REC];
    text-allow-overlap: true;
  }
 

 }

[zoom>13][zoom<16]{
  #poblados[target_NCANTON='LA UNION']{
    point-file: url("images/house-building.png");
    point-allow-overlap: true;
    text-face-name: 'Arial Bold';
    text-size: 14;
    text-dy: 18;
    text-halo-fill: #f2efe9;
    text-halo-radius: 2;
    text-name: [NOMBRE];
    text-fill: #9a4f50;
    text-avoid-edges: false;
    text-allow-overlap: true;
  }
  
  #aux[NOM_PROV='CARTAGO']{
	line-color: #9a4f50;
    line-width: 2;
    line-dasharray: 5;
  }
}

[zoom=13]{
  #poblados[target_NCANTON='LA UNION']{
    point-file: url("images/house-building-small.png");
    point-allow-overlap: true;
  }
  
  #aux[NOM_PROV='CARTAGO']{
	line-color: #9a4f50;
    line-width: 2;
    line-dasharray: 5;
  }
}