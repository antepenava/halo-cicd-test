-- liquibase formatted sql
-- changeset HALO:1764328962811 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_capa_x_group.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_capa_x_group.sql:null:d87d7d7bfdd6afc75a1c5220697173407507f456:create

create or replace editionable synonym halo.gom_capa_x_group for halodb.vw_gom_capa_x_group;

