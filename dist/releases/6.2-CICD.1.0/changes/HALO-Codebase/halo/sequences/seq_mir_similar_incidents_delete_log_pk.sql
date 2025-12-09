-- liquibase formatted sql
-- changeset HALO:1764328944115 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_similar_incidents_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_similar_incidents_delete_log_pk.sql:null:18b64adfc6ab72bb9bbd9ef86ece10515eeb798a:create

create sequence halo.seq_mir_similar_incidents_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

