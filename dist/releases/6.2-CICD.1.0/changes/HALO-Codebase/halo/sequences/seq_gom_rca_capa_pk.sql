-- liquibase formatted sql
-- changeset HALO:1764328931660 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_rca_capa_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_rca_capa_pk.sql:null:bc34afa3790b061a65ff59b1ebd8409b97f65964:create

create sequence halo.seq_gom_rca_capa_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache order
nocycle nokeep noscale global;

