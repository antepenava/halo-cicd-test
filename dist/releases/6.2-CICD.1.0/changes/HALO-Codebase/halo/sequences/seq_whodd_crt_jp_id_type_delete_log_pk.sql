-- liquibase formatted sql
-- changeset HALO:1764328957946 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_type_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_type_delete_log_pk.sql:null:d8d5441572c3a1e96f388bc437c8b6c08ecf325c:create

create sequence halo.seq_whodd_crt_jp_id_type_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

