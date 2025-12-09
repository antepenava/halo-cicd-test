-- liquibase formatted sql
-- changeset HALO:1764328956481 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_tree_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_tree_cd_pk.sql:null:7a20334a7f934354c00cbfeb795e1dd6ca8a7548:create

create sequence halo.seq_whodd_c_tree_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

