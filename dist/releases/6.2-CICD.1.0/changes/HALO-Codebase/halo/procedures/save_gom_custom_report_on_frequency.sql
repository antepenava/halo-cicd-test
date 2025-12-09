-- liquibase formatted sql
-- changeset HALO:1764246560909 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\save_gom_custom_report_on_frequency.sql
-- sqlcl_snapshot src/database/halo/procedures/save_gom_custom_report_on_frequency.sql:null:d3487a99c8188300be1a7c6b04a670da24e799e9:create

create or replace procedure halo.save_gom_custom_report_on_frequency (
    p_master_id            in number,
    p_revision             in number,
    p_frequency_id         in number,
    p_selected_reports_csv in varchar2 default null
)
    /******************************************************************************************************************
	File Name     : SAVE_GOM_CUSTOM_REPORT_ON_FREQUENCY
	Purpose       : To insert into / delete from tables GOM_CUSTOM_REPORT_ANALYSIS and GOM_CUSTOM_REPORTS_WORKSHEET_RPTS,
                    as well as connected tables GOM_CUSTOM_REPORTS_WORKSHEET_COMPUTATION, GOM_CUSTOM_REPORTS_WORKSHEET_CONDITIONS, GOM_CUSTOM_REPORTS_WORKSHEET_GROUP_BY, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT, GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_AGG and GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_SORT
	Input         : 
	Change Log    : 1.0 Goran Kutlaca, 28-JUN-2024, Initial version
	******************************************************************************************************************/ is

    l_new_analysis_id        number(30) := halo.gom_custom_report_analysis_seq.nextval;
    l_freq_name              gom_custom_report_analysis.name%type;
    l_freq_description       gom_custom_report_analysis.description%type;
    --
    l_app_user               varchar2(200) := v('APP_USER');
    l_entity_id              number := sys_context('halo_ctx', 'HALO_ENTITY_ID');
    l_app_id                 number := v('APP_ID');
    l_page_id                number := v('APP_PAGE_ID');
    l_session                varchar2(200) := v('APP_SESSION');
	--
    l_primary_report_columns apex_240100.wwv_flow_worksheet_rpts.report_columns%type;
begin
    if p_frequency_id is not null then
        delete_gom_custom_reports_on_frequency(
            p_master_id    => p_master_id,
            p_revision     => p_revision,
            p_frequency_id => p_frequency_id
        );
        select
            nvl(
                substr(analysis_name, 1, 100),
                'N/A'
            )        as name,
            comments as description
        into
            l_freq_name,
            l_freq_description
        from
            mart_dataquery_dec_drug_frequencies
        where
            id = p_frequency_id;
        /* INSERTING THE ANALYSIS */
        insert into halo.gom_custom_report_analysis (
            id,
            name,
            description,
            flow_id,
            page_id,
            master_id,
            revision,
            is_default,
            application_user,
            frequency_id,
            entity_id
        ) values ( l_new_analysis_id,
                   l_freq_name,
                   l_freq_description,
                   l_app_id,
                   l_page_id,
                   p_master_id,
                   p_revision,
                   1,
                   l_app_user,
                   p_frequency_id,
                   l_entity_id );

        for i in (
            select
                rpt.id as report_id,
                rpt.worksheet_id
            from
                apex_240100.wwv_flow_worksheet_rpts rpt
            where
                    rpt.flow_id = l_app_id
                and rpt.page_id = l_page_id
                and rpt.session_id is not null
                and rpt.session_id = l_session
                and ','
                    || p_selected_reports_csv
                    || ',' like '%,'
                                || rpt.base_report_id
                                || ',%'
                    /* additionally, take latest session reports from worksheets whose reports are not in P290_SELECTED_REPORTS_CSV */
            union
            select
                rpt.id as report_id,
                rpt.worksheet_id
            from
                     apex_240100.wwv_flow_page_plugs pl
                join apex_240100.wwv_flow_worksheets     ws on ws.region_id = pl.id
                                                           and ws.flow_id = pl.flow_id
                                                           and ws.page_id = pl.page_id
                join apex_240100.wwv_flow_worksheet_rpts rpt on rpt.worksheet_id = ws.id
                                                                and rpt.flow_id = pl.flow_id
                                                                and rpt.page_id = pl.page_id
            where
                    pl.flow_id = l_app_id
                and pl.page_id = l_page_id
                and pl.plug_source is not null
                and rpt.session_id is not null
                and rpt.session_id = l_session
                and ( rpt.id, rpt.worksheet_id ) in (
                    select
                        rpt_sq.id, rpt_sq.worksheet_id
                    from
                        apex_240100.wwv_flow_worksheet_rpts rpt_sq
                    where
                        rpt_sq.session_id is not null
                        and rpt_sq.session_id = l_session
                        and rpt_sq.flow_id = l_app_id
                        and rpt_sq.page_id = l_page_id
                        and rpt_sq.updated_on = (
                            select
                                max(updated_on)
                            from
                                apex_240100.wwv_flow_worksheet_rpts
                            where
                                    worksheet_id = rpt_sq.worksheet_id
                                and session_id is not null
                                and session_id = l_session
                                and flow_id = l_app_id
                                and page_id = l_page_id
                        )
                )
                and rpt.worksheet_id not in (
                    select
                        rpt.worksheet_id
                    from
                        apex_240100.wwv_flow_worksheet_rpts rpt
                    where
                            rpt.flow_id = l_app_id
                        and rpt.page_id = l_page_id
                        and rpt.session_id is not null
                        and rpt.session_id = l_session
                        and ','
                            || p_selected_reports_csv
                            || ',' like '%,'
                                        || rpt.base_report_id
                                        || ',%'
                )
        ) loop               
            --
            begin
                select
                    report_columns
                into l_primary_report_columns
                from
                    apex_240100.wwv_flow_worksheet_rpts rpt
                where
                        flow_id = l_app_id
                    and page_id = l_page_id
                    and status = 'PUBLIC'
                    and is_default = 'Y'
                    and worksheet_id = i.worksheet_id
                    and nvl(
                        regexp_count(report_columns, ':'),
                        0
                    ) = (
                        select
                            max(nvl(
                                regexp_count(report_columns, ':'),
                                0
                            ))
                        from
                            apex_240100.wwv_flow_worksheet_rpts rpt
                        where
                                flow_id = l_app_id
                            and page_id = l_page_id
                            and status = 'PUBLIC'
                            and is_default = 'Y'
                            and worksheet_id = i.worksheet_id
                    );

            exception
                when others then
                    l_primary_report_columns := null;
            end;
			/* INSERTING NEW REPORTS DATA */
            insert into halo.gom_custom_reports_worksheet_rpts
                (
                    select
                        id,
                        worksheet_id,
                        flow_id,
                        page_id,
                        null --SESSION_ID
                        ,
                        tenant_id,
                        null --BASE_REPORT_ID
                        ,
                        l_app_user --APPLICATION_USER
                        ,
                        l_freq_name,
                        description,
                        report_seq,
                        report_type,
                        report_alias,
                        status,
                        view_mode,
                        category_id,
                        autosave,
                        'N' --IS_DEFAULT
                        ,
                        display_rows,
                        pagination_min_row,
                        case
                            when nvl(
                                regexp_count(l_primary_report_columns, ':'),
                                0
                            ) > nvl(
                                regexp_count(report_columns, ':'),
                                0
                            ) then
                                l_primary_report_columns
                            else
                                report_columns
                        end,
                        sort_column_1,
                        sort_direction_1,
                        sort_column_2,
                        sort_direction_2,
                        sort_column_3,
                        sort_direction_3,
                        sort_column_4,
                        sort_direction_4,
                        sort_column_5,
                        sort_direction_5,
                        sort_column_6,
                        sort_direction_6,
                        break_on,
                        break_enabled_on,
                        control_break_options,
                        sum_columns_on_break,
                        avg_columns_on_break,
                        max_columns_on_break,
                        min_columns_on_break,
                        median_columns_on_break,
                        mode_columns_on_break,
                        count_columns_on_break,
                        count_distnt_col_on_break,
                        flashback_mins_ago,
                        flashback_enabled,
                        chart_type,
                        chart_3d,
                        chart_label_column,
                        chart_label_title,
                        chart_value_column,
                        chart_aggregate,
                        chart_value_title,
                        chart_sorting,
                        chart_orientation,
                        calendar_date_column,
                        calendar_display_column,
                        created_on,
                        created_by,
                        updated_on,
                        updated_by,
                        security_group_id,
                        l_new_analysis_id -- ANALYSIS_ID
                        ,
                        l_entity_id
                    from
                        apex_240100.wwv_flow_worksheet_rpts
                    where
                            flow_id = l_app_id
                        and page_id = l_page_id
                        and application_user = l_app_user
                        and id = i.report_id
                );
            --
            insert into halo.gom_custom_reports_worksheet_computation
                (
                    select
                        apex_240100.wwv_flow_worksheet_computation.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_computation
                    where
                            flow_id = l_app_id
                        and page_id = l_page_id
                        and report_id = i.report_id
                );
            --
            insert into halo.gom_custom_reports_worksheet_conditions
                (
                    select
                        apex_240100.wwv_flow_worksheet_conditions.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_conditions
                    where
                            flow_id = l_app_id
                        and page_id = l_page_id
                        and report_id = i.report_id
                );
            --
            insert into halo.gom_custom_reports_worksheet_group_by
                (
                    select
                        apex_240100.wwv_flow_worksheet_group_by.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_group_by
                    where
                            flow_id = l_app_id
                        and page_id = l_page_id
                        and report_id = i.report_id
                );
            --
            insert into halo.gom_custom_reports_worksheet_pivot
                (
                    select
                        apex_240100.wwv_flow_worksheet_pivot.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_pivot
                    where
                            flow_id = l_app_id
                        and page_id = l_page_id
                        and report_id = i.report_id
                );
            --
            insert into halo.gom_custom_reports_worksheet_pivot_agg
                (
                    select
                        apex_240100.wwv_flow_worksheet_pivot_agg.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_pivot_agg
                    where
                        pivot_id in (
                            select
                                id
                            from
                                apex_240100.wwv_flow_worksheet_pivot
                            where
                                    flow_id = l_app_id
                                and page_id = l_page_id
                                and report_id = i.report_id
                        )
                );
            --
            insert into halo.gom_custom_reports_worksheet_pivot_sort
                (
                    select
                        apex_240100.wwv_flow_worksheet_pivot_sort.*,
                        l_new_analysis_id as analysis_id,
                        l_entity_id       as entity_id
                    from
                        apex_240100.wwv_flow_worksheet_pivot_sort
                    where
                        pivot_id in (
                            select
                                id
                            from
                                apex_240100.wwv_flow_worksheet_pivot
                            where
                                    flow_id = l_app_id
                                and page_id = l_page_id
                                and report_id = i.report_id
                        )
                );

        end loop;

    end if;
end;
/

