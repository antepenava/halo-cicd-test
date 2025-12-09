-- liquibase formatted sql
-- changeset HALO:1764328957814 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_mapping_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_mapping_pk.sql:null:cacb65ab65059140f6a42dd54808da9cf7090ca8:create

create sequence halo.seq_whodd_crt_jp_id_mapping_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

