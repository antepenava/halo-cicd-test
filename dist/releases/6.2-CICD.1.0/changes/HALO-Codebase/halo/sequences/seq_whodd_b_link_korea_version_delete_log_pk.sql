-- liquibase formatted sql
-- changeset HALO:1764328952446 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_version_delete_log_pk.sql:null:4e5907d75f32ff4005400d25c85e0d437c3f2136:create

create sequence halo.seq_whodd_b_link_korea_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

