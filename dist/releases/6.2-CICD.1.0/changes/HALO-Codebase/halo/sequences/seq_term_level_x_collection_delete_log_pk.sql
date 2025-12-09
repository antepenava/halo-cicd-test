-- liquibase formatted sql
-- changeset HALO:1764328950520 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_term_level_x_collection_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_term_level_x_collection_delete_log_pk.sql:null:564d0c159b380f08b5deeb08727ccd36e8aa4cc5:create

create sequence halo.seq_term_level_x_collection_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

