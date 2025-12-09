-- liquibase formatted sql
-- changeset HALO:1764246134212 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_multi_tenant_data_sharing_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_multi_tenant_data_sharing_seq.sql:null:3475858e5de1dd3eb5623a598f122042be666266:create

grant select on halo.gom_multi_tenant_data_sharing_seq to halodb;

