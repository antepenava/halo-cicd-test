-- liquibase formatted sql
-- changeset HALODB:1764329668799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_master_x_product_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_master_x_product_temp_audit.sql:null:a9abc0f9101ffa935b44ee14bc2f026f384e9325:create

create table halodb.gom_process_master_x_product_temp_audit (
    gxp_master_id                              number,
    gxp_product_id                             number,
    gxp_revision                               number,
    mah                                        varchar2(500 char),
    databaseholder                             number,
    joint_escalation                           number,
    ccsi_in_place                              number,
    countries                                  varchar2(2000 char),
    audit_seq                                  number,
    old_new                                    varchar2(3 char),
    audit_user                                 varchar2(255 char),
    audit_timestamp                            timestamp(6),
    blinding_status                            number,
    product_type                               number,
    study_arm                                  number,
    entity_id                                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_process_master_x_product_temp_audit_id number default ( halo.seq_gom_process_master_x_product_temp_audit_pk.nextval ) not null
    enable
)
    parallel;

