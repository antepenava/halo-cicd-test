-- liquibase formatted sql
-- changeset HALO:1764328931535 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_review_comments_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_review_comments_delete_log_pk.sql:null:6dcdb5c80f2e1d08d054e6ff5ac2efec74653727:create

create sequence halo.seq_gom_process_review_comments_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

