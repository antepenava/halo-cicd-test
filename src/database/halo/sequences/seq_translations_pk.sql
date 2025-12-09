create sequence halo.seq_translations_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"764d11dedce1f69eb24cdfa165a7f45ca0aee719","type":"SEQUENCE","name":"SEQ_TRANSLATIONS_PK","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>SEQ_TRANSLATIONS_PK</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n   <ORDER></ORDER>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}