-- liquibase formatted sql
-- changeset HALO:1764328961718 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_activity_reg.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_activity_reg.sql:null:8b12276348db052376d095241285ad3d80761f7a:create

create or replace editionable synonym halo.gom_activity_reg for halodb.vw_gom_activity_reg;

