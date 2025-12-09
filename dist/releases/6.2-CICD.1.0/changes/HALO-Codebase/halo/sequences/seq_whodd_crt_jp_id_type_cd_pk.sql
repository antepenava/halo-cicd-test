-- liquibase formatted sql
-- changeset HALO:1764328957881 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_id_type_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_id_type_cd_pk.sql:null:ff855ba03239db29af01c9396c46ec5e5cf19a6b:create

create sequence halo.seq_whodd_crt_jp_id_type_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

