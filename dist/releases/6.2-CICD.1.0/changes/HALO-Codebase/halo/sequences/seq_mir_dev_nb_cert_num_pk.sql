-- liquibase formatted sql
-- changeset HALO:1764328940268 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_nb_cert_num_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_nb_cert_num_pk.sql:null:64cb489f4e4a9651246371dec03d0da28b3e3c35:create

create sequence halo.seq_mir_dev_nb_cert_num_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

