-- liquibase formatted sql
-- changeset HALO:1764328938822 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_soc_hlgt_comp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_soc_hlgt_comp_pk.sql:null:dc299cdf12b194fa07a61620fa70698d5c25640e:create

create sequence halo.seq_meddra_soc_hlgt_comp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

