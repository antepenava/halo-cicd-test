-- liquibase formatted sql
-- changeset HALO:1764328938210 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_config_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_config_pk.sql:null:cf1242adfbfab9b45f25d3de26d47154fc418ce3:create

create sequence halo.seq_meddra_smq_config_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

