-- liquibase formatted sql
-- changeset HALO:1764328982456 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idf_id_mapping.sql
-- sqlcl_snapshot src/database/halo/synonyms/idf_id_mapping.sql:null:548b1b27316fc1ce9bc22a96f37ab10d5bb677d3:create

create or replace editionable synonym halo.idf_id_mapping for halodb.vw_idf_id_mapping;

