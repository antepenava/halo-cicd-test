create index halodb.idx_mpd_substance_group_substance_last_modified_date on
    halodb.mpd_substance_group_substance (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"c1682575fe911d95e3af727fce9cb6ff5fbe4230","type":"INDEX","name":"IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}