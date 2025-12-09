-- liquibase formatted sql
-- changeset HALODB:1764329208977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_device_info_mir_device_class_ivdr_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_device_info_mir_device_class_ivdr_type_fk.sql:null:3bc7ff303550b1f1ec2edb3c360b793f676de1e5:create

create index halodb.idx_mir_device_info_mir_device_class_ivdr_type_fk on
    halodb.mir_device_info (
        mir_device_class_ivdr_id
    );

