Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD71606A339
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uYPpL1l9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Q4Km7qci;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqpPycLm;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3uMktqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GvVHZOePFE1BI4bE0bGAl1GpNtR4lzAfU8JQMYb9fzs=; b=uYPpL1l90JocoadehA2MoI4z8E
	2z7egGMYdpaj6FrPJgftLcAMNBYGR0K0rLW7D0mDpBW10mlAH74BbDbdUQ7RUmDi7jX3L2r+d2bSD
	YOXxfFeiThXtBK2pKwvCFq9KKGCkWOsUv1E69WbP6I8MPC/Z8p/EAzqlPkx1OJ+ACea+Xml2yNOKw
	EiVis8Z3JgLkEou07q5ajKjRjTEy8i8/3nqRg4VfLcrryfSGj9Ia/fjSHYbpyP7JhPsNpO1WnJjRF
	Acz7D5TzUueXGXClUK4t6vy1KaDjJpINPvTBwOGP4DhL9KEI9iwiwqAHkLIrfCWEpt4vT0v3YXFUY
	D92vW7Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr8-0000000BpX3-3lkk;
	Wed, 09 Dec 2026 11:29:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr6-0000000BpU6-1RHV
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=; b=Q4Km7qci2q5KUifTGwU86+mIAM
	Xs/zmXVD2OPfMB4Vl7BoEfMyjhZk9hKQuhFsgt9yvVtScCfqFFpjWkfcGIWTqCJNa1Ozw/pNQTPXZ
	3BADU4zPhnzHmdmVZEUJzIzCAh5m2xuldDvMXO5AhPhl5qZE9u00O0127IH3PeU2fZ3+T2IMzfBNf
	wkYTXIGo11rjAM5zAbcyAWp1c6fVcKWYer9aBxw0VuQXAbStmhjpoNRvp9ATY9npvD0Dr2wcyQC0a
	KfQq4bUvMXTiWLNy5z9W+CCTFeXsV9iIuHKgKmCcDUAMc3m+XgCmzYEwZiAOVSrHiXC+psODp4tgF
	qHdEPOhw==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqu-00000000dXN-1z8m
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:00 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBwv2324233
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=; b=MqpPycLm6goFl75Q
	623G+2KAbul33jh3xgvPIaSwt4JQ291DCGXCufEIYOZzo7iA5H9fzp64FhwzvrYZ
	8JQKm1639bOl0GtN4LMmsPavkq2C+W7csDHwhpcxwFg02NA6zt5SEr/UQS6gsgKv
	AEAllgM3gEEh9FgVDZhggO6yGTl5kuERygMWewvunLgoyM1ggOLW0ZAUDn2pyQSS
	XmIXbhVeu0sO1l2C6Fw8NDSxXxIhqrIUrWyRSoqS5TiKEOR8vIAKCvANkKXWeyGd
	zJXHk739WsyaAsCf9aykqbpo1oCPeLcCsWP5+93fz0JJeyPnfdNDNMwhN4DE4JsH
	AJv2/w==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh25m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:49 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c7f887ac6bso1356805b6e.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815728; x=1797420528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=U3uMktqxPIY5EdJa+yp8NP9GA9BCd2t5cjqzb1MwL2juCQ5qeJuq/OsH3CYqT9cSFE
         nPJ7TvnoXcK1SHOEAQf4w4m/OjXUo4Siem92yEmEeVD9XLN2GHhqKbzdgkuEKBkKM9ky
         PS0442fyUmwZ5V2JW1p5lP1YK3ga+cu1eoFRjjFD7T9+WM73ywJdPmjGH94hCMjhta3U
         7jQJLTHQV1H2+fqSK7F90ZaSPYozSvEERKlK4GP9zQbsCjq5+cm9lZaba1zXN259GksQ
         GyY0EnVRUwiedIWDGdH91ud1QelI17jdgrShEZnuMpmEEWy1whjBdhl70p0X3BLFHiqf
         lnqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815728; x=1797420528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cg1zLoSaJXsz4wLjOOKu+aKqunb7OSHErq7ajQ1G7K8=;
        b=lGwIEApaqiDD6RWYVRj0NiA0T4znT9YNNNuhN2/pE1vmf2VThrT6TNTw2adn/jQ54+
         NiX3bHlLIcx4XII1xmClaClWF4A3HpyQ82LfUeWlK6Q7lzaNao3CN2cdMjRkeEKElyh5
         NyxCP/2jIFaXhdtpaf7379anYVxgU/AQvt+LvgvMpAYiQ3v31Gpl26J4NFrBhO7lnwhg
         AEvycpf/L7jopD2+L+nR3DAZy6lwECqNpyNEvhTo1wXH9lcPTQWG/rG//fFhMJ37Y11z
         HXn5KT4O7YDT96QYr3g1vsN82pfKne3c9TRP6mMBxVgUPREJpWQe0LpHMxa7NmA22rYx
         2tyQ==
X-Forwarded-Encrypted: i=1; AL+hErF7tX09V75bPa0Q9xRuu5kUJ62luaZgj2XbwOo2DFlWNKSWsz5wnDOx4MoN7ZBChjtw2ZmkTSqF6II=@lists.infradead.org
X-Gm-Message-State: APuU4Z/uuJEgiJ5nnL5TeTXCfeamzxXJFoZLYrK5zKbMvrF7ofJTVEn2
	NCctOPJpf26AMEFhN71kEOj5TmVM2pZLRjz9GxkX23+Bf9Xx+Duh/DJm0YwDLMnSOKemzWAyEd6
	uAdYCpMgJGH1i2NYfncur5RTf93HGegA0D7B63tbpvnT8ympqhgR9TRNY318ifuuzLYHv
X-Gm-Gg: AZFdTZf3pprx7UUCUocwHQSaskzsm4vgiHeOHWMIO4eaYYSgDfxp58aCbMS71M/h2vo
	uMYgFCX0rpxVKI9RwrCR6OrsyllRwFm52Q+NEobz/9BNGp8mLvL2OKrfYUMGSMKhNnbXqigQ8+i
	Y6UkHsuPKyISEecm13f37sgEkcaeRTIEI9V51HTNBY9XY/FgrcDfdwKi2kL4tM3fPwwy5C0K106
	wMMynvWQ6nBG+HAWag0a7BNEaP4oXdIEVU34XQX3EW1M/LhhiUjcAMz+QpXp3tvfBNJw/ilSGJz
	Boa6SWJ5WBAh+rMrjHhTusimkU2DICzGQIHWLqUEqE7teFX7caD6C3TkCsMJ2+0zzUmeE4GKswU
	w35Lpid5kOEQzWCTG79DqEylaEc6ux9exRlCDTgmF6T3sUmcnRSFazT5Te5NbEIpPfMHqAu0U4I
	KhPvw7F5C/SKApL80fv/zj
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972658b6e.18.1796815728409;
        Wed, 09 Dec 2026 03:28:48 -0800 (PST)
X-Received: by 2002:a05:6808:4fcb:b0:4b2:8d7b:41b8 with SMTP id 5614622812f47-57f93e362fbmr1972630b6e.18.1796815727936;
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:47 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:36 -0800
Subject: [PATCH v3 3/5] arm64: dts: qcom: monaco: Add refgen supply for
 PCIe PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-8300_8775_refgen_1208-v3-3-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=1304;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=2q2ypTLym4EqTruYtagojTf2mMgo/PF4IYuvkO5LqgU=;
 b=PRMNbsOE8/CBbvKrsm3w62IQNkANHSqYAS9oDDA2piuBhY0CnWo8NeZhXamWxqxgjSF4OY4vb
 fpD5phB3il/Bw2nhJOAeRrUrtuXKbbG4DuCo5Vc7wc0w3AlCxN5Awbw
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-ORIG-GUID: DehNY4SyDomvl9KHQEb0DHkuPnizUZia
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXy4umQBUf4QsN
 ky8oOh6bfadSIlBUl/jMdujQuMmobndWXyaDkInvGVOXHgDhEc0qLNcnBiekqFt3XPRQCP8X8/4
 Zvh5APghGIZYxgsnrU2k9ce/fEFrc5Io+++QDYlsvOV9ERV2HEqtG9ZEoozFE+Br9iW4un0+F5O
 dsTsNKmPcSIV7mMlBjaGwcRCFKHM/h9fMl9B1czMYWPN62r3Hd0Lu9u89xceUz5f7OmGcmUZTb4
 6nP4ZbCSxsJYA1kG54PGZ2QlowwmHGTsmXwNMORiO0KpW2BuM7F57AmnpaWjHMPZixZIFthaIMK
 rfJmo+gnkLCSOaTk1CXUhTH7BqunJRYYPwCrtxqhsY12KFnKHrNQpXUnK6nQh3NMPUHv0fObpy0
 L5D+BO5cXzvd55eSPWrKWHYqvJ+QitbsHisDnzBqcINmel681xDGcls7qrUgSMzvb2/Z+SC0eg8
 rHBbMsHZRKC2mTJF62A==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193b71 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rLVSsyQljGi54ROInG0A:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-GUID: DehNY4SyDomvl9KHQEb0DHkuPnizUZia
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX+v6R9D0R8J3V
 DOH297BrLRtwPVbAwh14HfvSvZce2NGZHJA+Wsf8//iK/oGvLa5MYFKBjfBtmOEbnTj0bSz50DH
 immCawwmtOtLx7Hr7xhldFaJ/7T1eN0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112852_950629_23F923FD 
X-CRM114-Status: GOOD (  12.53  )
X-Spam-Score: -0.9 (/)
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

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

On Monaco, both QREF and the PCIe PHYs are documented to be supplied by
REFGEN2, but QREF is in fact supplied by REFGEN3. Because of this
hardware issue, REFGEN3 has to be voted for explicitly, otherwise PCIe
PHY init fails.

Describe the refgen supply for both PCIe PHYs so that the PHY driver can
vote for REFGEN3. refgen is an on-chip regulator shared across boards,
so describe it in the SoC DTSI rather than in the board files.

Fixes: 46a7c01e7e9d ("arm64: dts: qcom: qcs8300: enable pcie0")
Fixes: 7565ec017020 ("arm64: dts: qcom: qcs8300: enable pcie1")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 7b5955809866..4b5e31d5a6bf 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2542,6 +2542,8 @@ pcie0_phy: phy@1c04000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 
@@ -2785,6 +2787,8 @@ pcie1_phy: phy@1c14000 {
 
 			#phy-cells = <0>;
 
+			refgen-supply = <&refgen>;
+
 			status = "disabled";
 		};
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
