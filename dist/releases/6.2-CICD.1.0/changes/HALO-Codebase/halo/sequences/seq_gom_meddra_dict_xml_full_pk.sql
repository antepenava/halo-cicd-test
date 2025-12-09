-- liquibase formatted sql
-- changeset HALO:1764328929840 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_meddra_dict_xml_full_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_meddra_dict_xml_full_pk.sql:null:c2f08a1b2d433f12bae12ce6d36f4797adaf17ad:create

create sequence halo.seq_gom_meddra_dict_xml_full_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

