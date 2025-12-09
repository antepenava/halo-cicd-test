-- liquibase formatted sql
-- changeset HALO:1764328924609 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_nb_num_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_nb_num_pk.sql:null:f0e0ee408ee37e97a9fa22a936aa9d7b5b3ce408:create

create sequence halo.seq_gom_dev_nb_num_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

