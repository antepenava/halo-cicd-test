-- liquibase formatted sql
-- changeset HALO:1764328972927 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_meddra_dict_xml_full.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_meddra_dict_xml_full.sql:null:fa174182d68ba9797d28b6f9f4e97ee7dbc3506f:create

create or replace editionable synonym halo.gom_meddra_dict_xml_full for halodb.vw_gom_meddra_dict_xml_full;

