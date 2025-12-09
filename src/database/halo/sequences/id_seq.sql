create sequence halo.id_seq minvalue 1 maxvalue 10000000 increment by 1 /* start with n */ nocache noorder cycle nokeep noscale global
;


-- sqlcl_snapshot {"hash":"eaf73043c25fd511ec358b5d8f2e88b402da738d","type":"SEQUENCE","name":"ID_SEQ","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>ID_SEQ</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>10000000</MAXVALUE>\n   <CYCLE></CYCLE>\n   <CACHE>0</CACHE>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}