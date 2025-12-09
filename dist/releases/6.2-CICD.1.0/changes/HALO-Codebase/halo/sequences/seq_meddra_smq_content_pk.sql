-- liquibase formatted sql
-- changeset HALO:1764328938343 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_content_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_content_pk.sql:null:01513c1449d7df4c83dfeb4ad04ffc427cfd9e08:create

create sequence halo.seq_meddra_smq_content_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

