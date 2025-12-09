-- liquibase formatted sql
-- changeset HALODB:1764329700274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_mfr_inv_code_choice.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_mfr_inv_code_choice.sql:null:b5ec2f83974eb3563b857b66dd2f8ca2f205f0ad:create

create table halodb.mir_mfr_inv_code_choice (
    mir_mfr_inv_code_choice_id      number default halo.seq_mir_mfr_inv_code_choice_pk.nextval not null enable,
    mir_mfr_investigation_id        number not null enable,
    mir_mfr_inv_code_choice_value   varchar2(8 char),
    mir_mfr_inv_code_choice_type_id number not null enable,
    seq_significance                number,
    last_modified_date              timestamp(6) default current_timestamp not null enable,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

create unique index halodb.pk_mir_mfr_inv_code_choice on
    halodb.mir_mfr_inv_code_choice (
        mir_mfr_inv_code_choice_id
    );

alter table halodb.mir_mfr_inv_code_choice
    add constraint pk_mir_mfr_inv_code_choice
        primary key ( mir_mfr_inv_code_choice_id )
            using index halodb.pk_mir_mfr_inv_code_choice enable;

