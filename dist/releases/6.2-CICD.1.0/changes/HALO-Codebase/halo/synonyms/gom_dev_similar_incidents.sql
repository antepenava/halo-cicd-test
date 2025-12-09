-- liquibase formatted sql
-- changeset HALO:1764328965138 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_similar_incidents.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_similar_incidents.sql:null:b6254b55e302844da201349e8d41eea94e955836:create

create or replace editionable synonym halo.gom_dev_similar_incidents for halodb.vw_gom_dev_similar_incidents;

