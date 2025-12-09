-- liquibase formatted sql
-- changeset HALO:1764328958254 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_atc_preferred_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_atc_preferred_delete_log_pk.sql:null:4afc09bc18151bd87ccbb103f6f6ba6700985b24:create

create sequence halo.seq_whodd_sdg_atc_preferred_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

