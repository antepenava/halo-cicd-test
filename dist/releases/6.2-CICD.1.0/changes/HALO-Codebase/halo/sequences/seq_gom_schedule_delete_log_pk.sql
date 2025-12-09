-- liquibase formatted sql
-- changeset HALO:1764328932099 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_schedule_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_schedule_delete_log_pk.sql:null:0d0c05dd46f091df30bf382537abc469c662c943:create

create sequence halo.seq_gom_schedule_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

