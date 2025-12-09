-- liquibase formatted sql
-- changeset HALO:1764328917893 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_review_comments_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_review_comments_seq.sql:null:f3aea432bfed287037df29dc3b9164787c0b6fc3:create

create sequence halo.gom_process_review_comments_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

