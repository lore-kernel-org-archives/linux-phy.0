Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFB3606A335
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M1nFunns;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMvrpoMG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cAVziXp/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gUEiwExBsQLbEGukiBv1g//IRbkjJchdFVaqevIgsbI=; b=M1nFunns5lZ3Os23jKTr5Q782c
	jLSmA1fq4IGJPCYT43jtjbWkANa6Np+fFUAxcz4q0j/aXSabr4l5elktedKaoP5meOdyTyNuWnK6u
	Ee0AxB76F+cFhasyXqhQLTGUxFIEXLMC/g4qflvJfSsVUzQ6wTFo9sn3s6KNS4c+HRg01fsnvaYte
	pf/NLuKmaF0ekYaSTKABmmn9/gNB1WN9VoW9W2pumEFejCoxjDDZH6RkLrVq2xDF+TbkGZyCU8mV+
	64LKp/EOFmPNVGLwhy3PjZgPNIZ8LZBQpcXKVpLZVv//pulbzfnEoLig0J5INU31zaf9umEMoke2Y
	efB+ut9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXl-0000000BJQx-1YHT;
	Wed, 09 Dec 2026 09:01:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDWv-0000000BJJ6-3xk6
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:22 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aaFm709116
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BMvrpoMGyfOS6vgd
	adNAhm8n3xVzw0LG+I6w/Ai/PoSt+nl9Jk5S1j2/bRxjyKhwmMiWiryfwa32qmTo
	dOg0QMbLG4UyC6O7ViYt7ki+7N4XzHuLfu5xuXh6i/MDDlavJuBLLe4Ulsq3NZuD
	lcqPZaTLgjqa0HHsQWLmRpgOL/cLDf6EfL9yBfFK/SYqOGQcUvWB+YoXhhb7NYk6
	bKiQgs7n6E5LI/T1nAEpOAD/4PcPXEERbE1U5K0vYKKoMGZQnktmC9pT7lXiC+3W
	HcOzzK3pRilBxmVp1sagtmNCzZsJFrpOTjWkcFjqLeIN0x/kmDMEdHtJW6AF0jGY
	P+4Z/g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92gyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f022026e60so7513305ad.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806803; x=1797411603; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=cAVziXp/6lQoel1XubIF/vhWriWCW9WIz/BK1DDx4+3e62eNu52EDGSl0M29tn7jQW
         QEcMsCBRkfbfqDjKWKCtrQ+dEzxixQdJwIZuzk3qObtFgdyhCH1V32sBsyW1qQDUC/Uw
         sAiogH8mP6bN0FfiS3gCGLBZJVXCbQq0lOQ9ztofvsjYguqrnA+mS7iB2Iy7SzcBzqTi
         IfDya9D/Fap7c1MkrdtzYBeI4Rp4tSPSDGhzBW6HT5ggQ3+FccZruAaJESZXr2YQLRmA
         gJR/qDjIwnzQDA3BfTSrW4tDSA+5LFwf8zaYf9JJL43SsTn1S+Qi9qfEyaNoLbvICmkN
         9l0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806803; x=1797411603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=EOSFUY13wP/94zw0to9fs8f+8EvMGHl55QZ7iv+oGpmj64qF2AWG2G/cI+LOgL2Clx
         Q3xL8UhH7YZOXM3Pkm9w9vjOsPwZT02I2/ceYvWTuthP49hOHI7TWQh+/RhImaJacHkY
         2TQC9CrgaAohKF38MzU4z2c4u3zsm9s8BLbvJ9zOu74B8OwtoC83g0YUystx3wZ5lLxv
         TDCErwWG3qSRqVY6aC97s4jxfjopt2ffWWPN1uco6/okffjOBgmboapT2nvC0bFUvb63
         rchfzFUXjr+w+Bs22G/gE375AFfs8HKOaJFeFCUnkU+xMPYSSS4j2QASZFIseKuelP07
         0Phw==
X-Forwarded-Encrypted: i=1; AL+hErGY4+ljJs5qVKMKO6vJcjx4DroP/UuHU60+Mcxtk3znvWJAZ3SOQkNN4AK97y3nnOXNIwTAtRuf0a0=@lists.infradead.org
X-Gm-Message-State: AB4q+uG8lXK89xs1RjcWL4JhN/raizQDfaj8hydhaMHa6KZuR4Qz4thI
	Gora1pi8yeDAeAh56BkASi1W//Be1lrZG1q+x6oQME632TVUuSbHKfR1AeWuE58oQMc1U0oXYyR
	xqWlNaA52jg22YvStQbD57ulgQYfr3KPpt396eg3ZHdZgqtkgFfWf57vb4cETeUZlDfdf
X-Gm-Gg: AZFdTZdlLCKzmetw5SMLrnR3i3obf8I7bQmkKyfHZtHNFAiWYOWELa5hrbXvUbwsHiU
	l21qsE8OllqID43g84tmVCPaYPuw91hNlrjifeM46/w4yakHy5rlsktIMI/lztjdFdD/P/yJG2j
	XeOCFDo1wJSPwM3M/P5Esxi9seFvRFqbGqW+atq5YG5vKFvedfBMAsXOhlTAl+j3Fr6asYvwNgN
	zkd1W72zXgkObw8puwjGk9V/NBmy02wuRv+E5An1K2vJcLysafrHahzOFZeLJQ2r0nt/tI+gspP
	UZ7WoEPPP6FMVcpnJY1DLPC14tl/PgLkqijfml85aow37kGo1EmAfomVbeiBLpRyiJ9ubDRJI+O
	wM33/gOCujIhv5Y8QNLfgUgCRHvUUTG367nyXL2z+wTo9k7Z6NnzV0xChGKJslHL91CBQw6ta6w
	Cp
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325285ad.3.1796806803501;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325105ad.3.1796806803060;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.00.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:24 +0530
Subject: [PATCH v7 01/11] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-1-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=5r7hDqOm623btC5PT9w14oWuBiq2DpoPYikDqNNPEpcI55nhICQ5SoTWC+0JpfUty3Rb/FKv2
 to8stT9GCgBCXrDLEuFZ531gTs6z9cLAWKaV0sCzwrHVDxqSvoeq22m
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b191894 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX+3BXie1aIt/X
 GrX7ESntt4OUAvxgo18jwT1RXOy6dKLshDxTwdOnOmIlTOrgMnV0U/rXpyeQyJyhTsroKqTb1O1
 QrF5v0lto1mb0CMOnYIKW0bErdceohFR4oEIhaNePZOWF7byzRQJ1p9mqaj282karD6HgobezjL
 jBbmt8dcXzqMy+ZzLHMWXGFNqV3uwlWqIOiCA38FiL2eaYkl461/61oYa0cyAZml07plxgO06p5
 wEmVWE0NieTJYEt8TSOtdAancHwV3aXrmCFX54n3bml5VgcsHvMLlSCVkOo8q3uFGhC/Epiej5L
 9f2O4hc1C4n1SCnoBsQUSACiIfG7B5HUIkTldKnu60soS4vm1ePK+iJ0wwPT9Bun84o/KrDoS22
 GMsFao/e4Af/gcu4MMFiKN9cMK0b6KD6ZxQHgW6jaq2JNtE3MnAu3Ny+uKxd73j5p1DnWnP54AR
 gr3aAKSlpSCt6GDuerw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXx6suIY5f80hS
 sjQt5yQD4B7wA5EtaL7TZ6WAFlJq+IgRI2dWJG/TXWsUJd97Q5vWoe8uegR20RpkfkfJ2twbdnL
 Nfs0cUysNB2/oS5vsgNownfUmDtmfRA=
X-Proofpoint-ORIG-GUID: _3HSxeuqblTqnKvSUk2Du9sQUC8bm-EN
X-Proofpoint-GUID: _3HSxeuqblTqnKvSUk2Du9sQUC8bm-EN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010021_321391_41CD228D 
X-CRM114-Status: GOOD (  13.89  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add the new DP-specific QSERDES COM v8 header file and update the
register layout to use DP-specific status register offsets for
C_READY_STATUS and CMN_STATUS registers.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..80a909fcef8e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -52,6 +52,7 @@
 #include "phy-qcom-qmp-dp-phy-v5.h"
 #include "phy-qcom-qmp-dp-phy-v6.h"
 #include "phy-qcom-qmp-dp-phy-v8.h"
+#include "phy-qcom-qmp-qserdes-dp-com-v8.h"
 #include "phy-qcom-qmp-dp-phy-v10.h"
 
 #include "phy-qcom-qmp-usb43-pcs-v8.h"
@@ -328,8 +329,8 @@ static const unsigned int qmp_v8_n3_usb43dpphy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	[QPHY_DP_AON_TOGGLE_ENABLE]		= QPHY_V8_PCS_AON_DP_AON_TOGGLE_ENABLE,
 
 	[QPHY_COM_RESETSM_CNTRL]		= QSERDES_V8_COM_RESETSM_CNTRL,
-	[QPHY_COM_C_READY_STATUS]		= QSERDES_V8_COM_C_READY_STATUS,
-	[QPHY_COM_CMN_STATUS]			= QSERDES_V8_COM_CMN_STATUS,
+	[QPHY_COM_C_READY_STATUS]		= DP_QSERDES_V8_COM_C_READY_STATUS,
+	[QPHY_COM_CMN_STATUS]			= DP_QSERDES_V8_COM_CMN_STATUS,
 	[QPHY_COM_BIAS_EN_CLKBUFLR_EN]	= QSERDES_V8_COM_BIAS_EN_CLKBUFLR_EN,
 
 	[QPHY_DP_PHY_STATUS]			= QSERDES_V8_DP_PHY_STATUS,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
