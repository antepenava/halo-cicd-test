-- liquibase formatted sql
-- changeset HALO:1764328957684 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_mapping_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_mapping_cd_pk.sql:null:a430b2b3de7ba2c6dd8faec4445e5aaff90cc587:create

create sequence halo.seq_whodd_crt_jp_id_mapping_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

