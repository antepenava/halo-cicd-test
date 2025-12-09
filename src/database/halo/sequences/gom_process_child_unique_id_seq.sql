create sequence halo.gom_process_child_unique_id_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;


-- sqlcl_snapshot {"hash":"eb77833bdc9fff2c77737212caa48734075d5d22","type":"SEQUENCE","name":"GOM_PROCESS_CHILD_UNIQUE_ID_SEQ","schemaName":"HALO","sxml":"\n  <SEQUENCE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>GOM_PROCESS_CHILD_UNIQUE_ID_SEQ</NAME>\n   \n   <INCREMENT>1</INCREMENT>\n   <MINVALUE>1</MINVALUE>\n   <MAXVALUE>9999999999999999999999999999</MAXVALUE>\n   <CACHE>0</CACHE>\n   <SCALE>NOSCALE</SCALE>\n</SEQUENCE>"}