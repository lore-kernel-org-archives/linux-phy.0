Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5D3606A32F
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2RYeplO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqWxUjqP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSeCVPb4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c3B2YxuCPN70QPv+nTmpi/071IwWHvFWmQjoD40hO10=; b=E2RYeplOTPN9V8LJIjPfXhTyuP
	hIahj77tsyrUrOUazGg8gUtGcolvo/P1FryftrwttUT4ZzKvaNgDNvGG9jftR8o8ut44BC9MLprrP
	NBHGLFNh9s0JpvXqjbWufo0RN6X6RSlIisfk0HNf2+OyN77LNobSz4B9zMxMy5OFAa9Jyb6PQCwVJ
	oqLSMgOHdJkhBC4b6bgyCtrICyEdvc/MVkISpCYH+NmtoPaqNqateM++YxQn+u9vtjHf7JkiwDUf6
	oy+da31RN02P7UrCHAVHF8cv3BEs/3efR41I1/Z3wM8iOPd9l9rWjAHwrArZfguBpkyuwLIzFKpY1
	3Fe2J8Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9q-000000086jb-3t6D;
	Tue, 08 Dec 2026 03:46:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9l-000000086g1-2H3Q
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:46:26 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQpc420876
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=; b=gqWxUjqPLIuL5ZoP
	Pfvu55rKRVndnwITmeTL6LkOXaIBLXEw8/I+JjgmuN9uo/Qa3sGLuR7PA5Z2mvc8
	rKpUBOEXR71rDH7dXD9ZSuTwamPY+SUWyXKReTrLdqjxfDIPZuSBYQ1elrgthRRo
	ctBKZZ+NWl14n93WPrD6lgkinhq+X+4sJ+7I1ah2u2YkMQUFXt9mci+fuW7IYPFT
	AxrFRRF7afFxnJmGgVfOghTI51mJ+ZPqbpzdJFEUaKxcq23t/pEo93byTGZM0QRc
	bFEoW8jTI46Ou9IetaBguv+rJN5ZC/dXotGcSSxYWD7w6U3uEbaqGhbzN98J00BP
	2zX+nw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauc4ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040056fd0so3279835ad.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701579; x=1797306379; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=JSeCVPb4HqssMq7gBOpCUOVBk7Ssf/CHlp5yCcTZ0r8ZtY96O2QehP6DjP/9n2ftM0
         S7vEev7xRKZKApk9RPxgf2L2GV2cgFFFiofiAy5p7rhPrXO8FkuNdgLXP3CroXv6wjok
         ouqoBBTjirp9m3518cKia3K7AZz6kUGFTrHfTbVFoY/+uIpnHsI6jLTMGnE7vVnBsoQK
         ZoEBg0u1hSjGShGRRL3OCuCdCULGGIL1Mgv8/noM9fuX425d4iJ++vRPljr3XwPm/aEP
         lA6thqay4QBlVoqbY2SB9pCLqoF4MzO4ciz5DTeDqkeRm3Ihq852KHZtol+PaksI4mZn
         NLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701579; x=1797306379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=fvnt11KeL3/gi+0VHogHJSjmecwlmwOzS7EwRxsAEXDKyxErZOJ6DJZVPZfgmPP/DK
         qex3KCzoCCdiQZ1v2XjZuzrA0UtVv1lB2WMeMFygLQGi/qCTCCA6PmxZ14A3DyDGh/yT
         IJIqgnec8RSyroPd/mP//OzsARPlXhAQWx7jd1GwA+PUN3znqOXMUqVzK7XGjt7oyV+k
         9V37h+b9krJ1lBKKX5c+4qK6Tn1aEed/Az2SbOygGqKobJhExAnmdUtmJHZlmw+vhuhH
         K1oUPEuBAOUD0hby5NVYXvZmH9F4W1yGLwSaTvp00QNopnBY04NGmCpWhIJ/m00GF+6y
         tQRA==
X-Forwarded-Encrypted: i=1; AL+hErE9L964DamsLumnyL3CORFGfLL1lDTs6qipGNn7GieEufC8Szh34U/ongcxmjc0RlTsgHT9uwAMu1I=@lists.infradead.org
X-Gm-Message-State: AB4q+uGQfHZ+Ldw5Z/SfVq54qLWZpxwNeMe07m1qGkZzX6uR8YSUga1e
	aaY3xVsproM8d7SfBebt3tXEmMBpebRo6Eeu9ycIm9jMyf0Qhr+XjPK/zna/99jm3snDQIvElES
	Kqj6u0U1r0zJlEObdS8nOUQCNSYwxNket02NsUKQBeWEkHmyrJV1URzif+u/rUr4maOxM
X-Gm-Gg: AZFdTZf6Byp33zVk0mEqHETQVLLqBATy+KKm3RSEcXNPIPOmApuPS9KV+rRXz2Q75vC
	I+dldSUE+ZEGGAVRAXsoAmW+gTEkXbqcM7dSZL7kMTjQIw0HUcYPYevW0XXHEd/aPsy9Yzj8a5E
	ZIR8iCVD0G2oM/Tbo5xEtcynsZ2yBrHvihsOXwl3x+KwZ3WhSdrc+z5ccHKuyLnobhdMgs4orcQ
	LFVY1b4KDdS9KEYAfJp5cFPYAxo5sxCxeDH1JN04zl/g9Ijw6FfNSJUx7Gq7auhjflAvCqjLNYZ
	LZC+Y0kXuuNRNIqY09RG/GrpbtACOjMFjR+MRPlbutKryhz2KJ45b62+2Fcp37fc6zyxlYwAMTd
	CgLKTgz2ccbV9DPrCjECn/GfP7cLe5Yfj9CsSW5WKovJxvyWB9G0UGLedYtSqXV35S/pOJX6XbM
	uEz7oo
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577575ad.13.1796701578879;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577285ad.13.1796701578391;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:52 +0530
Subject: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX5SaZXp4n5NtM
 YE+uZQJ8W6FeJ/xcTqna6sBe1PAlObfYwpchl45oyI9rRhOsI/yZe6wmPuQPrSmuoFTuC6/RU2d
 uPe1wi2boVYaIMqn2FUY8LIr5qoLt+o=
X-Proofpoint-ORIG-GUID: GUK_x2GoRla_xz31O2Yodt9On59h213N
X-Proofpoint-GUID: GUK_x2GoRla_xz31O2Yodt9On59h213N
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b177d8c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=NuUCN_VPl_z90dSYpTgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2xR1GDBimUtr
 v21uiNcvln1fuyhaJPe+q+lUNkcWVlMbF+NU5DZvFkvYVqn89mMLkX+/ge0m268pFfeVBA3OZcN
 962Lxtbg+DEHeozG5lHFMV+jHCiewvI4aN6LO6px0O2x+Aaepb6MfSF8Vn/URBMCtNp5ck6IpqU
 +KpToRT8pEe82f8Aj5hujM1CeM5y/UgKNsXHHqmzs5o6jFw+2NUe4oG/EDdMTjhgTPIT7yr7njI
 BW6GP57l+6+Ai0Rf1HNvAQVZNkF8vMzSwx18D/3mfDafgJPWOzjMkryvTSoto/qp8k+Q/lgNPEW
 EeBtLioWcj5vKaOclSMVqk8Al+OiSUZu9OBoRNWOYv1yJfUF1Mcd41tEcVweXNNrTLbFpziVasX
 CtSCTg6+JHlwdS5siFSBkzY3u8J3YWD1i8NfkRXsGTl1QvIbtmolIIqoJsF3Ct6oiuD/MnLsgRD
 tyNxhMCt37AligMmx+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194623_091816_270A4A7B 
X-CRM114-Status: GOOD (  16.02  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB and PCIe GDSCs need to remain enabled across system suspend for
certain use cases, such as USB host mode and PCIe non-D3cold. These
GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
their first enable even when consumers no longer require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers dynamically request this behavior
only when required, and clear it once no longer needed, allowing the
GDSC to be powered off when unused.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
 drivers/clk/qcom/gdsc.h |  2 ++
 2 files changed, 23 insertions(+)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7b064f988bb4b330c8784cab82e43b2d..7b2b9ad0485e6035af6c72d035ceb2bb8f4155e5 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -345,6 +345,13 @@ static int gdsc_disable(struct generic_pm_domain *domain)
 	struct gdsc *sc = domain_to_gdsc(domain);
 	int ret;
 
+	/*
+	 * Skip GDSC disable if consumer drivers requested
+	 * to keep the GDSC ON in HW even after suspend.
+	 */
+	if (sc->hw_stay_on)
+		return 0;
+
 	if (sc->pwrsts == PWRSTS_ON)
 		return gdsc_assert_reset(sc);
 
@@ -746,3 +753,17 @@ int gdsc_gx_disable(struct generic_pm_domain *domain)
 	return 0;
 }
 EXPORT_SYMBOL_GPL(gdsc_gx_disable);
+
+/*
+ * set_hwmode_dev callback for GDSCs that let a consumer request that the
+ * GDSC stay powered in HW across suspend, instead of being torn down.
+ */
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable)
+{
+	struct gdsc *sc = domain_to_gdsc(domain);
+
+	sc->hw_stay_on = enable;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(gdsc_set_hw_stay_on);
diff --git a/drivers/clk/qcom/gdsc.h b/drivers/clk/qcom/gdsc.h
index 2f9665b664e606234fcc632c3f6b302a448d06a7..12bf74a1b2a431cefdab955de15ae6b01db7a10a 100644
--- a/drivers/clk/qcom/gdsc.h
+++ b/drivers/clk/qcom/gdsc.h
@@ -79,6 +79,7 @@ struct gdsc {
 	bool				needs_icc;
 	unsigned int			icc_path_index;
 	struct icc_path			*icc_path;
+	bool				hw_stay_on;
 };
 
 struct gdsc_desc {
@@ -94,6 +95,7 @@ int gdsc_register(struct gdsc_desc *desc, struct reset_controller_dev *,
 void gdsc_unregister(struct gdsc_desc *desc);
 int gdsc_gx_do_nothing_enable(struct generic_pm_domain *domain);
 int gdsc_gx_disable(struct generic_pm_domain *domain);
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable);
 #else
 static inline int gdsc_register(struct gdsc_desc *desc,
 				struct reset_controller_dev *rcdev,

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
