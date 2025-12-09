create sequence halo.seq_whodd_c_unit_l_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"adb1e34215135e14d1466881c6ce4c16d9939c2c","type":"SEQUENCE","name":"SEQ_WHODD_C_UNIT_L_PK","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>SEQ_WHODD_C_UNIT_L_PK</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999999999999999999999999</MAXVALUE>\n   <CACHE>10000</CACHE>\n   <ORDER></ORDER>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}