-- liquibase formatted sql
-- changeset HALO:1764328924035 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_data_load_history_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_data_load_history_pk.sql:null:8e495347b27f6a7bf98d843aef85394556745aa3:create

create sequence halo.seq_gom_data_load_history_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

