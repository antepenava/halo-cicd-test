-- liquibase formatted sql
-- changeset HALO:1764328957750 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_mapping_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_mapping_delete_log_pk.sql:null:fae637dcf24748f9b933149866c686fddfb02793:create

create sequence halo.seq_whodd_crt_jp_id_mapping_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

