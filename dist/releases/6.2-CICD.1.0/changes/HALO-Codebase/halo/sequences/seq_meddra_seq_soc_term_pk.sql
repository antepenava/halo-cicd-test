-- liquibase formatted sql
-- changeset HALO:1764328937952 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_soc_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_soc_term_pk.sql:null:510d910b86475426e7bc85cad5440fb90ee90066:create

create sequence halo.seq_meddra_seq_soc_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

