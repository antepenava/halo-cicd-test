-- liquibase formatted sql
-- changeset HALO:1764328943668 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_psr_participating_country_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_psr_participating_country_delete_log_pk.sql:null:7c47f9258a520efafd9d0ee7adcb17e98c45688a:create

create sequence halo.seq_mir_psr_participating_country_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

