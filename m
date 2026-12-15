Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F2606A681
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUU5BxAs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WNEAmK+Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W9qKO6ZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+meFIxM+gNwPo3ctBLZ1Am6M2hFDoEPNeCtNnEZ4XT0=; b=qUU5BxAs+WxVvtyGtlL5rXSDHz
	GDwyjeMnWdyJokJWAEOksF+9FFNcSqBej3pcXfMHjUVUCZCNGkGTJLUd3KUn6B1KaF748Hb1eUkw/
	rs1YMNlSC1ntYIuZ6RWW1q9GMpK0nMvuOlutTk2l/+ZfHzUSwYYKrwBm4uGZU3P1ZN1+O78n1J5kw
	7smlFZajFCf2daBy7KwG1MmLdqWugSFfXeQJHxD5JsiDw8O/vTtM1/7iD5xu3/KT8G9QftKZrcY7S
	2niAIF0ovxhxBG+ztwBrai2Z/a2xjhEpexlIzNg8OqN1ra0MSg8+11fmKiIGyIj1ZmFdoAxrSlOWJ
	CqVKQl9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcx-0000000BPIz-2wK5;
	Tue, 15 Dec 2026 18:51:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcu-0000000BPHk-46Ic
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:54 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKcB1406945
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=; b=WNEAmK+YyQTdjCZ8
	PMittxc763WAQOykPUOATlMTRyHHHW0cadgJDh9mIVgs2MMSSZ/VQuAoTxHHwvYG
	ZhG2dK3JaupPnEnpaYl5/wszm8SV8TPLCd8a+Hfb7RzSzQdf5LOJB5wUnXzavEca
	CW8I+Tcfyc76/2Bsdg6oHqPCtB2ZCAQ7TThAYXwk8RhKpNxo+eoTeRJ9eyFpHjTg
	UTeb2btTPRxl+7PKJkoqh8iWxZeKpcpD+Kz67Lnic6ILLsmeDPiOB4Y8uYdCb3oc
	uWp+C/7ml3YVzkPNqQNIGF+bfPYXqCvqvS3TZ7XTNeHFMdyqM+oJOXfS//E95iN9
	AeiKbA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdpp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:52 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d32919a3so25812346d6.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360712; x=1797965512; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=W9qKO6ZBaj9B6OIyGLztJ54MMeY4Q+d2zUjPBzBs9k6PytIx4/yXREFyPjE+5LE3Eo
         LeBuQPo3p1qXvdHVjLDX8q4ebflq5Cl1eq5RV75wKYIO7AtW0S5ewg5eyNgTIpi5mPsC
         XjrjDJIXQuOJ/QJgLO8/Znn8zIqZpzZ0p1v+Ije8MKmxptMHs06ZTvP/t9KUynKgKMon
         N4rch8ZBBCiNuZQ97VFxkSKQKM+9HYF/PUteXDFdxCXNo0XnHMuV+T7WC08kwtVnOoGC
         I9Pwj2+rWgd/Cq5nEyW20btd2RSXQIe0snmjxkjYZJlZrHeaHRAddKXxzLWrfPs6L4Yz
         RxoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360712; x=1797965512;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Y8Wa/Q5EuKTbL92t7r03WFCVFzGP0+XWVXr5V7SIZI=;
        b=MenUpT+F/GYCDrIuBfuGO9+PCM9xp/V5aDvyEwg3Qd0qDYkdW/zahjptLercRHMGJq
         KmTQd9G1SQ/F7RZuxm6kjnTnkURxkWFNs2QSv5pq8wyJDOgyhNDGXbIyenvouYTY8gl6
         K5jnREejQTyY8KQQACtn3AoukK6UwtNXJ/cS040+K+aktepRCU4ZXX60a7GHbngmzARd
         0OPhpWIzlIH7HjfXwDABFZz7xn/dAqWYpVw5lE5qnZcRcMQ/fBoTN6vVwJm2xqQWBol9
         12Lwq9w4faeO/2sjqNKcVPfMbjJFHTiuE0plCkyXuDxOsuxxAIFf+YawY0YgwSs5FiV1
         Ligw==
X-Forwarded-Encrypted: i=1; AL+hErF/7Br2suB/Sp6phEiiAahEYR997TvYpLHeWjZKvyavLWUjZZycaEXDa23daMtn/9ifLgk9wGB6Uvc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHwyqncLyUyg8/PVM5YkyRoW/eKLeOAE1e/4GdVKH8O+pCUBrvR
	SlBMzpXu+7OK3JuZgLiY+715I/5qBsbyFdHSNfDGkOptcTcmCcjjvrwJ7VTxDU/wr9NDHSQtzYc
	F/OJvS43KOMzTuw9ee7/M4/UR6ZRH1jXV07r+jG3itTXGdokmmQP9iIv+X6GFg/JG3F5Y
X-Gm-Gg: AZFdTZeYrsAqgYdnsTexqcJA8W/bc2s/xv2frshUezsLgxKvD37wHsFwHmVxKym8F8T
	BvPF4HNCf2gs1+ea1/+i+lMOYVnjBn8ACMyBqcdSAn+iQQ7/nuiTBCLM1zIM+UqSxlzBA6jZflD
	Ot5tF67RNWI6U/Nb4ig9kuxMzu0Wq+9WS+tNH1k2bSCNvM9jwIYDZUNatzBxF3wJNjD6KtjzqUv
	wM+dcg+/RDC0q1cksbRLZmAjGcj1ToxpCBRpL2WoVZ5BkIvEcoWK3g4Rh69/ahODOmj8ID2IHjC
	Fa1lFq7yGNW7LH/qsmwBsav5OObOFuxuMUgPjndo6KOf8hMklfcT6fdNs6FKTONTbRybJG4YrMl
	IBB5X2cvG3q36moFi2Yl2he4iHVZ4NdxijwPbjoUWeT1M7Vpv18U/OxiAug8jQUS/Tn92PNeIW+
	O9LJ6lkghjliFxYuDSVqJ6otGq+bqLUc9sjQwUuHL7gyXMP/06gwFAWQ1Ne0jPeIYULzqWDcbq
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4839461cf.12.1797360711692;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
X-Received: by 2002:a05:622a:481b:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-5603dd6ccf9mr4838831cf.12.1797360711212;
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:40 +0200
Subject: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ym+70tMUP5jpNov/pfFZFqusL3zm1NYcNjQ/opwc0VA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw8CDy0CMup0GMFdIV0GeDhG4kzy0D+PihRt
 59bR3TceMKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPAAKCRCLPIo+Aiko
 1RW2B/41GOVVWU4of7bSNiXw+irjgLkHHssZauWXV0jh8XIz2W2Nh/r5lYf0DYvU+6TAbvvFPbv
 wz7zNK8EJb6bFfi77/ZZ+vADzMPKWwnJ2FbithcxlhvOi6/CWxGFFMzFZ5K72kf8R2osLXwcAHT
 qrDIrlV1akz8kDs2DoetXgF59cV8oyJTRohsWlFbi0I1LYKVNC1ZVPVjtjMCmRW7q9mbJHnYSxk
 gObBytoNb1FGyAb5aVYI2VwYDD5adLk09apk+DhpJHdXoV0SX0YUb65Sk0cl/73QataLkgAf/Ck
 vDqioT7CmjZfsRcLfEVmJ2Tzqspe7kVJDrIz0VygsH5B3bzK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXzAf/ChY/AukF
 APN068nbxN51FejjpcKY5j4A86H3ml/RuYimWqU3sD6UXMO0Yrt+s+bCc39FFW7NsfE5Y1rCJP5
 i01LZz5pAOV86n2g6JYleVw4r9ZJRL0GYCKJm9kBgfzLbY7SSW4bqT1ioXHtpsggHEiv5Z3cLCI
 DABIwf04J64stynotsuGWrlfqwRFqzF5x83zPwLeGcVpgSgMKQHY5v9JjKGuCD2vk7HV7GGyTzb
 SI8H4NUpB72i8SR9p2ShA4IXDLMkKMZC/hZGpd2J7etuVgblJ78tFrhgS1auN3x8JBEng4+J25S
 y7J1A3Vdkw/Dc1QdjrgkmFtp3QmkwBHh7Nea4yyAU8oIKLV/DD4riBa997Z+Hnyc57D0Hu2hvxO
 GHydjL8oeSKBJdVXEwa3flppDC/7B0i6hqd0ey+fBvv5v1fiRMwOFr+WlMuFpe32uyjEO9ZXuH8
 ZvtkLNXWQ51yPY3e/Aw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c48 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=-G2FjYHkgHLnUNxFrX4A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX+UM0WcrglJvQ
 FWxrkCbW7cply3ed34IWzT/ZcZ5vwwBMlMlmRd/yQKhgHgRCS6YVXpK6qWKyiyxOlO/3KwFJVTS
 Yc6tk/p3nEkJ3vPO24mafAXgVit6tUg=
X-Proofpoint-ORIG-GUID: pULpQ1zo7vnUBshT-BtYS70H1jp9WpAR
X-Proofpoint-GUID: pULpQ1zo7vnUBshT-BtYS70H1jp9WpAR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105153_034515_C374C28F 
X-CRM114-Status: GOOD (  12.14  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
requires the CX corner at nominal or above while operating. Set
use_rpm so the common probe attaches the power domain described on
the clock controller node and the GDSCs register as its subdomains,
letting the genpd core propagate consumer performance-state votes up
to CX.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8974.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gcc-msm8974.c b/drivers/clk/qcom/gcc-msm8974.c
index 92ad35cfb75e..8f2a0514efcc 100644
--- a/drivers/clk/qcom/gcc-msm8974.c
+++ b/drivers/clk/qcom/gcc-msm8974.c
@@ -2830,6 +2830,7 @@ static const struct regmap_config gcc_msm8974_regmap_config = {
 
 static const struct qcom_cc_desc gcc_msm8974_desc = {
 	.config = &gcc_msm8974_regmap_config,
+	.use_rpm = true,
 	.clks = gcc_msm8974_clocks,
 	.num_clks = ARRAY_SIZE(gcc_msm8974_clocks),
 	.resets = gcc_msm8974_resets,

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
