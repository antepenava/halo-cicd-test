-- liquibase formatted sql
-- changeset HALO:1764329055883 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_grip_expedited_reporting.sql
-- sqlcl_snapshot src/database/halo/views/view_grip_expedited_reporting.sql:null:9549afab48808632fc8e85bc4a7a9975d5b44d02:create

create or replace force editionable view halo.view_grip_expedited_reporting (
    "Core process",
    "Workflow",
    "Requirement ID",
    "Open_record_in_new_window",
    "Requirement Name",
    "Type",
    "Is expedited submission required?",
    "Country (territory)",
    "Destination",
    "Domestic",
    "Foreign",
    "Only inside EEA?",
    "Only outside EEA?",
    "Fatal",
    "Fatal (Device)",
    "Public health threat",
    "Life-threatening",
    "Other seriousness",
    "Serious (Device)",
    "Serious (health-deterioration)",
    "Non-serious",
    "Non-serious (Device)",
    "Serious (Device deficiency)",
    "Other criteria",
    "Other criteria specified",
    "FU by CIOMS I report",
    "Include literature",
    "Submit literature to HA?",
    "Causality (Relatedness)",
    "Exclude Unknown/unrelated reports from study source",
    "Listed",
    "Unlisted",
    "Listednes according to",
    "Initial",
    "Follow-up",
    "Final",
    "Only include medically confirmed?",
    "Include if received from LHA?",
    "Include lack of efficacy cases?",
    "Filter on MedDRA collection criteria",
    "Filter on MedDRA collection name",
    "Include non-valid Cases?",
    "Include non-valid Cases - Keyword",
    "Include lack of efficacy cases - Collection",
    "Include if drug not administered?",
    "Keyword (include if present)",
    "Keyword (exclude if present)",
    "Format",
    "Other format requirements",
    "Is unblinded data required?",
    "Should PII Data be included?",
    "Are cases submitted electronically by HQ?",
    "Do local timeline apply?",
    "What controls the reporting interval?",
    "Other interval - specified",
    "Timeline",
    "Timeline (days)",
    "Day 0 definition",
    "Other interval controls - specified",
    "Definition of days",
    "License matching logic",
    "Product group(s)",
    "Product(s)",
    "Product criteria",
    "Products in scope",
    "Other product criteria",
    "Studies",
    "Study cross reporting",
    "Deactivated?",
    "Custom tags",
    "Internal timeline",
    "Notes",
    "Is submission done by investigator?",
    "Final approved",
    region_id,
    master_orgentity_id,
    master_orgentity_dest_id,
    current_task_name,
    creator,
    "Country ID",
    "Current Revision",
    "Revision",
    "Last updated",
    "Include Placebo cases?",
    "Clinical reference type",
    "E2B Message type",
    "Include non-clinical trials",
    "Custom SQL required",
    "Organization",
    "Advanced condition",
    "Build custom conditions?",
    "Other reporting criteria",
    "Letter template",
    "Start workflow (auto-scheduling)",
    "Type ID"
) as
    select
        'Requirement intelligence'                                                                  as "Core process",
        wf.wf_name                                                                                  as "Workflow",
        rule_master.master_id                                                                       as "Requirement ID",
        null                                                                                        as open_record_in_new_window,
        rule_master.master_title                                                                    as "Requirement Name",
        rule_type.type                                                                              as "Type",
        decode(rule.child_num_29, 1, 'Yes', 0, 'No',
               '')                                                                                  as "Is expedited submission required?"
               ,
        terr.territory                                                                              as "Country (territory)",
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = rule_master.master_orgentity_dest_id
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
        )                                                                                           as "Destination",
        decode(rule.child_num_7, 1, 'Yes', '')                                                      as "Domestic",
        decode(rule.child_num_8, 1, 'Yes', '')                                                      as "Foreign",
        decode(rule.child_char255_7, '1', 'Yes', '')                                                as "Only inside EEA?",
        decode(rule.child_char255_8, '1', 'Yes', '')                                                as "Only outside EEA?",
        decode(rule.child_num_25, 1, 'Yes', '')                                                     as "Fatal",
        decode(rule.child_char255_32, '1', 'Yes', '')                                               as "Fatal (Device)",
        decode(rule.child_num_16, 1, 'Yes', '')                                                     as "Public health threat",
        decode(rule.child_num_26, 1, 'Yes', '')                                                     as "Life-threatening",
        decode(rule.child_num_15, 1, 'Yes', '')                                                     as "Other seriousness",
        decode(rule.child_num_3, 1, 'Yes', '')                                                      as "Serious (Device)",
        decode(rule.child_num_15, 1, 'Yes', '')                                                     as "Serious (health-deterioration)"
        ,
        decode(rule.child_num_13, 1, 'Yes', '')                                                     as "Non-serious",
        decode(rule.child_num_12, 1, 'Yes', '')                                                     as "Non-serious (Device)",
        decode(rule.child_num_20, 1, 'Yes', '')                                                     as "Serious (Device deficiency)",
        decode(rule.child_num_19, 1, 'Yes', '')                                                     as "Other criteria",
        rule.child_char255_33                                                                       as "Other criteria specified",
        decode(rule.child_num_22, 1, 'Yes', '')                                                     as "FU by CIOMS I report",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = rule.child_num_2
        )                                                                                           as "Include literature",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 78
                and lv_numval1 = rule.child_num_27
        )                                                                                           as "Submit literature to HA?",
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_16, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_16, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(lv_numval1)
            where
                    lv_refid = 18
                and lv_numval3 = 1
        )                                                                                           as "Causality (Relatedness)",
        rule.child_char255_39                                                                       as "Exclude Unknown/unrelated reports from study source"
        ,
        decode(rule.child_num_23, 1, 'Yes', '')                                                     as "Listed",
        decode(rule.child_num_11, 1, 'Yes', '')                                                     as "Unlisted",
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = rule.child_num_17
                and current_revision = 1
        )                                                                                           as "Listednes according to",
        decode(rule.child_num_5, 1, 'Yes', '')                                                      as "Initial",
        decode(rule.child_num_6, 1, 'Yes', '')                                                      as "Follow-up",
        decode(rule.child_char255_38, 1, 'Yes', '')                                                 as "Final",
        decode(rule.child_char255_13, 1, 'Yes', '')                                                 as "Only include medically confirmed?"
        ,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and to_char(lv_numval1) = rule.child_char255_12
        )                                                                                           as "Include if received from LHA?"
        ,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and to_char(lv_numval1) = rule.child_char255_11
        )                                                                                           as "Include lack of efficacy cases?"
        ,
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = rule.child_char255_19
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
        )                                                                                           as "Filter on MedDRA collection criteria"
        ,
        decode(rule.child_char255_20, 0, 'Only schedule on the selected SMQ', 1, 'Do NOT schedule on the select SMQ',
               '')                                                                                  as "Filter on MedDRA collection name"
               ,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = rule.child_num_9
        )                                                                                           as "Include non-valid Cases?",
        rule.child_char255_28                                                                       as "Include non-valid Cases - Keyword"
        ,
        (
            select
                master_title
            from
                gom_process_master
            where
                    to_char(master_id) = rule.child_char255_10
                and current_revision = 1
                and nvl(master_deactivated, 0) = 0
        )                                                                                           as "Include lack of efficacy cases - Collection"
        ,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and to_char(lv_numval1) = rule.child_char255_15
        )                                                                                           as "Include if drug not administered?"
        ,
        rule.child_char255_40                                                                       as "Keyword (include if present)"
        ,
        rule.child_char255_27                                                                       as "Keyword (exclude if present)"
        ,
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_14, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_14, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(lv_numval1)
            where
                lv_refid = 700
        )                                                                                           as "Format",
        rule.child_char255_17                                                                       as "Other format requirements",
        decode(rule.child_num_24, 1, 'Yes', 0, 'No',
               '')                                                                                  as "Is unblinded data required?",
        decode(rule.child_char255_35, 1, 'Yes', 0, 'No',
               null)                                                                                as "Should PII Data be included?"
               ,
        '[Field is obsolete]'                                                                       as "Are cases submitted electronically by HQ?"
        ,
        decode(rule.child_char255_2, 1, 'Yes', 0, 'No',
               null)                                                                                as "Do local timeline apply?",
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_3, '[^:]+', 1, level) l
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_3, '[^:]+', 1, level) is not null
                ) r on r.l = to_char(lv_numval1)
            where
                lv_refid = 74
        )                                                                                           as "What controls the reporting interval?"
        ,
        rule.child_char255_30                                                                       as "Other interval - specified",
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_5, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_5, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(lv_numval1)
            where
                lv_refid = 75
        )                                                                                           as "Timeline",
        rule.child_num_1                                                                            as "Timeline (days)",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 76
                and lv_numval1 = rule.child_num_4
        )                                                                                           as "Day 0 definition",
        rule.child_char255_31                                                                       as "Other interval controls - specified"
        ,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 77
                and lv_numval1 = to_char(rule.child_num_21)
        )                                                                                           as "Definition of days",
        decode(rule.child_num_10, 0, 'Default (match rule country on license country)', 1, 'Schedule on licenses with same ingredient'
        ,
               2, 'Ignore licenses (do not check if a license is present in the rule country)', '') as "License matching logic",
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_process_master
                join (
                    select
                        regexp_substr(rule.child_char4000_8, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char4000_8, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(master_id)
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_wf_id = 841
        )                                                                                           as "Product group(s)",
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_process_master
                join (
                    select
                        regexp_substr(rule.child_char4000_4, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char4000_4, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(master_id)
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_wf_id = 721
        )                                                                                           as "Product(s)",
        decode(rule.child_char255_18, 1, 'Only schedule on the select product(s)', 0, 'Do NOT schedule on the select product(s)',
               '')                                                                                  as "Product criteria",
        null                                                                                        as "Products in scope",
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_4, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_4, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(lv_numval1)
            where
                lv_refid = 89
        )                                                                                           as "Other product criteria",
        (
            select
                listagg(master_title, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_process_master
                join (
                    select
                        regexp_substr(rule.child_char4000_5, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char4000_5, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(master_id)
            where
                    current_revision = 1
                and master_wf_id = 401
                and nvl(master_deactivated, 0) = 0
        )                                                                                           as "Studies",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 30
                and lv_numval1 = rule.child_num_28
        )                                                                                           as "Study cross reporting",
        decode(rule.child_char255_37, 1, 'Yes', '')                                                 as "Deactivated?",
        (
            select
                listagg(lv_charval1, '; ') within group(
                order by
                    1 asc
                )
            from
                     gom_lv
                join (
                    select
                        regexp_substr(rule.child_char255_34, '[^:]+', 1, level) r
                    from
                        dual
                    connect by
                        regexp_substr(rule.child_char255_34, '[^:]+', 1, level) is not null
                ) l on l.r = to_char(lv_numval1)
            where
                lv_refid = 79
        )                                                                                           as "Custom tags",
        rule.child_num_30                                                                           as "Internal timeline",
        rule.child_char4000_9                                                                       as "Notes",
        decode(rule.child_char255_6, 1, 'Yes', 0, 'No',
               null)                                                                                as "Is submission done by investigator?"
               ,
        decode(rule_master.master_workflow_complete, 1, 'Yes', 'No')                                as "Final approved",
        terr.region_id                                                                              as region_id,
        rule_master.master_orgentity_id                                                             as master_orgentity_id,
        rule_master.master_orgentity_dest_id                                                        as master_orgentity_dest_id,
        gt.wf_task_name                                                                             as current_task_name,
        rule_master.master_created_by                                                               as creator,
        terr.territory_id                                                                           as "Country ID",
        rule_master.current_revision                                                                as "Current Revision",
        rule_master.revision                                                                        as "Revision",
        rule_master.master_lastchanged                                                              as "Last updated",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 1600
                and lv_numval1 = to_number(rule.child_char255_36)
        )                                                                                           as "Include Placebo cases?",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 740
                and to_char(lv_numval1) = rule.child_char255_21
        )                                                                                           as "Clinical reference type",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 741
                and to_char(lv_numval1) = rule.child_char255_22
        )                                                                                           as "E2B Message type",
        decode(rule.child_char255_23, 1, 'Yes', 0, 'No',
               null)                                                                                as "Include non-clinical trials",
        decode(rule.child_char255_24, 1, 'Yes', null)                                               as "Custom SQL required",
        (
            select
                master_title
            from
                gom_process_master
            where
                    master_id = rule_master.master_orgentity_id
                and current_revision = 1
        )                                                                                           as "Organization",
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 31
                and lv_numval1 = rule.child_char255_26
        )                                                                                           as "Advanced condition",
        decode(rule.child_char255_24, 1, 'Yes', '')                                                 as "Build custom conditions?",
        rule.child_char4000_7                                                                       as "Other reporting criteria",
        rule.child_char255_25                                                                       as "Letter template",
        (
            select
                wf_name
            from
                gom_wf
            where
                wf_id = to_number(rule.child_char255_9)
        )                                                                                           as "Start workflow (auto-scheduling)"
        ,
        rule_master.master_type                                                                     as "Type ID"
    from
             gom_process_master rule_master
        join gom_process_child              rule on rule_master.master_id = rule.child_id
                                       and rule_master.revision = rule.child_revision
                                       and rule.page_id = 27
        left join gom_process_master_x_territory gt on gt.gxt_master_id = rule_master.master_id
                                                       and gt.gxt_revision = rule_master.revision
        left join view_territories               terr on terr.territory_id = gt.gxt_territory_id
        left join view_master_types              rule_type on rule_type.type_id = rule_master.master_type
        left join gom_wf_task_instance           instances on instances.wf_task_processrecordid = rule_master.master_id
                                                    and instances.process_record_revision = rule_master.revision
                                                    and instances.wf_id = rule_master.master_wf_id
                                                    and nvl(instances.wf_task_instance_completed, 0) = 0
        left join gom_wf                         wf on wf.wf_id = rule_master.master_wf_id
        left join gom_wf_tasks                   gt on gt.wf_task_id = instances.wf_task_instance_taskid
                                     and instances.wf_id = gt.wf_id
    where
            rule_master.master_wf_id = 121
        and rule_master.revision = rule.child_revision
        and nvl(rule_master.master_deactivated, 0) = 0
        and rule_master.current_revision = 1
        and ( nvl(
            v('P1028_SHOW_ALL'),
            0
        ) = 1
              or ( ( v('P1028_COUNTRY_FILTER') is null
                     or territory in (
            select
                regexp_substr(
                    v('P1028_COUNTRY_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) r
            from
                dual
            connect by
                regexp_substr(
                    v('P1028_COUNTRY_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) is not null
        ) )
                   and ( v('P1028_TYPE_FILTER') is null
                         or type in (
            select
                regexp_substr(
                    v('P1028_TYPE_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) r
            from
                dual
            connect by
                regexp_substr(
                    v('P1028_TYPE_FILTER'),
                    '[^:]+',
                    1,
                    level
                ) is not null
        ) ) ) );

