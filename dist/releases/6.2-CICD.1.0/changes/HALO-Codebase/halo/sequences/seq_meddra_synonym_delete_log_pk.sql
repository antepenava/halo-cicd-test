-- liquibase formatted sql
-- changeset HALO:1764328938999 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_synonym_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_synonym_delete_log_pk.sql:null:b26d42bd35c5b700c9d8745edcbc78fb13ec4f4f:create

create sequence halo.seq_meddra_synonym_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

