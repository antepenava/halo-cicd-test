-- liquibase formatted sql
-- changeset HALO:1764328958537 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_content_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_content_delete_log_pk.sql:null:3d7cdabbd17d85eb895072d75e70d8425b6b2bf7:create

create sequence halo.seq_whodd_sdg_content_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

