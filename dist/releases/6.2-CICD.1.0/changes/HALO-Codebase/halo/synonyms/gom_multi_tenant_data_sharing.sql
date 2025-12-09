-- liquibase formatted sql
-- changeset HALO:1764328973063 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_multi_tenant_data_sharing.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_multi_tenant_data_sharing.sql:null:6b219f854b33d0efeb81f185a61f703b89e3d21f:create

create or replace editionable synonym halo.gom_multi_tenant_data_sharing for halodb.vw_gom_multi_tenant_data_sharing;

