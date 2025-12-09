-- liquibase formatted sql
-- changeset HALO:1764328940403 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_nb_id_num_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_nb_id_num_pk.sql:null:4ca2033dcc7174a5c05264c8f03b732636bf13a7:create

create sequence halo.seq_mir_dev_nb_id_num_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

