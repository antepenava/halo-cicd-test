-- liquibase formatted sql
-- changeset HALO:1764328938461 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_list_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_list_pk.sql:null:498f9dc9df753167c5e7fed2e34919384d6ed8e9:create

create sequence halo.seq_meddra_smq_list_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

