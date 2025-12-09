create index halodb.idx_ref_incident_trend_desc_fk_fk on
    halodb.mir_incident (
        mir_trend_id
    );


-- sqlcl_snapshot {"hash":"cf7a875537cfc7814276da5e36f5de19534f5605","type":"INDEX","name":"IDX_REF_INCIDENT_TREND_DESC_FK_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_REF_INCIDENT_TREND_DESC_FK_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_TREND_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}