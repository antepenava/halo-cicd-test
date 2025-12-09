-- liquibase formatted sql
-- changeset HALODB:1764329635184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_mir_device_info_mir_device_class_mdr_type.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_mir_device_info_mir_device_class_mdr_type.sql:null:2ac17f725dd4f41da9fae6b2f8bcfb5b9ab67b3a:create

alter table halodb.mir_device_info
    add constraint ref_mir_device_info_mir_device_class_mdr_type
        foreign key ( mir_device_class_mdr_id )
            references halodb.mir_device_class_mdr ( mir_device_class_mdr_id )
        enable;

