Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA60606A329
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DejxUxU/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=giIvzvUd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PjEKmhdg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VF/zIuPuu7RrIxIoFEzAg3TH4Q1c/6aos6DfrT1Vsr0=; b=DejxUxU/RNPWxfhZw638szw88+
	rb10/PqlF+qQCokGkMQ+KTW3DPhZxsnSFsGvvt4Yf2Yhv+9z0QSGGkGp3ehVlHXW89icdTBRG0CH3
	WLGTc3CGxiPF+4BOi058dbYDV26FEAO7a+0yVIS1/QwsW2+PWxkBsala83Y+VcDPk55vbvBh5gDfr
	MtBytaXhP6JLHSc+/A7xJLZ0eOfbcmuOGWH/MnnhCx+URrKgX51zic7ZyFuc6kDl7PpPWzg4aamWb
	crWzrDSs1ZkgI4INsOsThwVvdN4fBStSMVtXlDH98ZP/jfMHxcvlLc8INq/tRMugCaKorG+NkfiAO
	2AnsZ2ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXct-0000000BPGf-20cd;
	Tue, 15 Dec 2026 18:51:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcp-0000000BPG4-31x1
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:49 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxL93110054
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ThdUglU7Uc5pbPtt0HmgcG
	aQTqoMuo4FR4b7SN87wtM=; b=giIvzvUdtI4ibBRN+vn1nRy47GxU+wlt8tjLGh
	IQUUksj8zTBopevShUEY4X4P9+YnKTiD828Dm9/U9FfMpwNPAGtqwJ5dZRgLUU60
	ZYMwHAQ+/SUlZ3fHzo2MQRAqzVxobnV6p6TdHj6C/6Rl3oUpK4MJXOwBX+Mbh6vB
	VuoOIW/pDpCzrmBrayDCbEJ2pJNsVRZ0KJWyUqyYLoR8P+A8cjF81TjTKAYEtrwd
	wABNkRXk6Vy5PurWZDvg+r3JwdJBxEEyRjgto3qpROHce6GFdpFYjDcFBvP8eb3Y
	bmLtAk2BODU1ZSocmNrvhjqGF8VdqM5dwN3qIQMyZI9HW0vQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy43h5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so19446161cf.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360706; x=1797965506; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=PjEKmhdgaoZkU640F4aHFjW1NQbDaHGOMBAHeO9/iUFAeuTFTUOAPvdq0HXkdEzC6g
         yQU51hdkr3x5wJ8uT6RXslKEHLwCpz/gq/QCTKcQTluXP9AfqVeQho0Xv0qZk94iekm6
         vVLfPziVLxDmQ21EO2sNPgp3d0W32fQKtKswHS/+5KeQzlP5w3zslbbHMj4mNXVHsMlI
         8r0A1B3e/q/oGMraccXsBeDMMh3e/TFvTjszBiAFkyhOOLoknvrIXQNrJFp5vSHvlQra
         swzsu2k1Xs6REGUwlreYG3SnffsxWmQKAcE+cZC+tNsTa2m63I3XZp2XvNPxuMpV48v+
         J8Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360706; x=1797965506;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ThdUglU7Uc5pbPtt0HmgcGaQTqoMuo4FR4b7SN87wtM=;
        b=mdjwnkOUfcJ1Bhf+8movkq+0R748SeAEbf/cKfLAHZ60sC711RYyvc3aVTWUITVdkp
         mb9xgnD4L0WsWrqqZV0vmJZNcign/O4DlgqyX6asFac4Fdg4mmguZR455pLCyF1EQ5JK
         hD4It1QzlW25QrE1zGqFFwmZDAtJ/pAZePg+VrTwYY+Divlx7KDbrCevNj7ZaQYj9iHN
         Fatw+cnePlI+zCzDDVpvlyWPaNvBXMNRWYutHvRNJ7lSxBA3/wNc3IbZ3Oa8Bneyrk4g
         +Wpmjb8mS6jwhyi98BwhTqn1SBlpOFjaXxC6+TJSJIz0ld6v+ygefwo93dav4g1DAkZm
         OtLQ==
X-Forwarded-Encrypted: i=1; AL+hErF7/dL4+uQw7jZqcgtw3FSGAPad/fQMgPTItL5cHBhxluxxBZ00f+G9xU4Hjgi174ILpaVbh7qRdgE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcIT8RIKNNKiXFzDNVxJRljgdChZTOvxKwWN9dJM4TM01X8r6T
	NGj3IkQiCM9nO4YyIOpium7aCo7E6XNkzIY8ZVTiXKytkHqIPYZt53qapOqCUozODIYJ77Nq9YG
	27LAelIO5lcI52DmopjHmXa6sORBn7UZETgMoS8jg97drniI46NiijjUp/jKDafrMwoQa
X-Gm-Gg: AZFdTZd7VszpmWpgB3p3TvqGdyGqfDAt8NyA1GGKWF+EqRFK9ewC/wM+xHINfc2MMwM
	SL+dhGInoH3l839fJyg1EfpvOCgYmTA4kRIN2T9HJf62Iu0ENJKwwhAZnYhMjdf4EqWFd9xBGLY
	zSeIesiK+pblWMXmt8rbdIlq9Pftm+Rt6UdL9uK/kjuwIW+l1+8uyRubJ9GFrYuuhmSeiE2Naa9
	A4pbHG/CqEqBgA9R5sxPYWxpyoEObjqYQV13bnf5S3m3slhAgjWJWzJzu2w4gr4rvT6F8ShT6xn
	LK6e6SEJxQMG1mmbPNpY4mjw8H702vjzI0wExB8lcHMO8eSgOFFEho8zpcGNeMUkRPmjj/SIdI1
	HkSFYLJ3kajJdomXJsNhnhYT2xNWx1+nm0PRtQqbMsxhxaX/3Ej8ujwDBmDiRL39TxK8uP4+hkR
	s1XlfOQTJ6rDrfiU7Ka5JZT5Rp0ZfLXfdgilkMAEgifyr5Q9oMJbc9ZrAeCakfa/4UxCvrQOg7
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4566341cf.16.1797360705847;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
X-Received: by 2002:a05:622b:30b:b0:55e:ac9c:589f with SMTP id d75a77b69052e-5603dcfd29fmr4565721cf.16.1797360705306;
        Tue, 15 Dec 2026 10:51:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/8] ARM: qcom: msm8974: enable HSIC controller
Date: Tue, 15 Dec 2026 20:51:37 +0200
Message-Id: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADqMIWsC/3WQzW6DMBCEXwX5XKf+iQFz6ntUORizLq5qSLwGJ
 Yp49xiI2h7ay0oj7cx8u3eCED0gaYo7iTB79OOQhXgpiO3N8AHUd1kTwUTJas5owFDr6kgnbGm
 P3lJV8tbqznWVqki2nSM4f90i30+7xqn9BJvWnOdGhMuUu9K+9lOVm/8okrRWmkutas1b3cyC/
 MbbPVxw9e3ZwGzvz74DQ7XhUjGjGcjj09waBGrHEHxqigGu6TUYTBDJStx7TGO8bT+Z+Qb4//k
 zp4yCclqCqUrnzNuIeLhM5muNP+RBTsuyPABvnVW/aQEAAA==
X-Change-ID: 20260810-msm8974-usb-hsic-561bc9dfd757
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3486;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZNYYdLJSd5858T+KAttl8r5PwpndFmVqBRCM7fGvPmo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw7GHAc0bE5641Dq6itS75tJGJ50j0NTJv4V
 Pv8+UkzP/CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMOwAKCRCLPIo+Aiko
 1Y71B/9dhcuUqe4CIaKA+qQ52Is/5QfPSDtB9mluD3wZPRB+JXV5bhOzBT6bL5TKpLib6hFI0vi
 nABHU6eeo5YaAVOHc3o+SIGzCDK50sp/lK0hf4vc/kaPUAB828EIzFoYg6Fvr6OJOmAJCHSoGHB
 RHyHP94LBrGAkOzvzHuzT7XspTRj8REhBsw7VKM43wo5+4Te9EsiiP3ygbuhnYyXzYx+fXHPy/e
 LQlFqiXhG+SLY1C5nV04Py+yZHC6HEtGoQSIOHyKSvoRtVNo+asTjGrbsjHw5fzCOND1fF8Xa4w
 1JCBzTit1VuzwFiB5qDjJmyqoxJ71+hFY0tKHXnmAfxT4hIJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b218c43 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=hGm28a_5fu51trlJ3j8A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: pDyIiH-zwIQusVb8kkm8f8AIR6eFAmHx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3FfHX2s/ZIhe
 W5eCwgQruZEQo922pvM0i8TU6LWNnZqo4CCPmKC93G/qVbIx3yiKnXVOLQcGmcbtsQZZ+9Qprrc
 ij9bVqma2Z1xWokhRuynS48104C8cu+7jeIZ5IvRx172ImsWXNJJ8ILIqHG7/Je2SLn3+wRu2tR
 k9EgmkUuvC5k0UfRmbVCB7m6I/2ti6fL65JItTipubHz5/nB9+ZSH5GMXQnuGECmDLzK2DN9MkO
 81aO4jm6Z89R74WSfuM8R/cv1V8FqM3mQjMwWx9kGKbGdY3fkold+nBjo8W+2qKk/W4xr/HZSXi
 LIgp2c8zQu2k4zwbwdvOpiYSAWY62hElqIG/N8S/+2+TqYJ4eGrn7NFrgqdF7P7GtmFJt/Ws89N
 0FAYLxZAIPAg3csKyBuGnoe1t1XUrmVkHl6DPI+FbPLkzKvrIqhfPErx9D4gpQH1fQTejiYwU1f
 j9xbVLafXMob+aRXA+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX09oibk12fGz/
 K+6nMWuDR6j83HJi8yrrINJZ/Dth2g8nus2fjVfwcxUrU4BAi/OvKgxEYpRNxdKpXqabdrzDN51
 TAF38Zxum1PEzGtkWmtnhXWnNzdlXFA=
X-Proofpoint-GUID: pDyIiH-zwIQusVb8kkm8f8AIR6eFAmHx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105147_780783_0144F441 
X-CRM114-Status: GOOD (  14.31  )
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

Qualcomm MSM8974 incorporates a special version of the ChipIdea
controller, HSIC. Enabling it requires some quirks, which were not
present in the kernel tree up to now. Wire up the controller on MSM8974
and enable it on APQ8074 Dragonboard.

The ChipIdea changes were split to a separate series, going through the
USB tree.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next and on USB3 v2
- Moved the ChipIdea patches to a separate series (Krzysztof):
  https://lore.kernel.org/r/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com
- Dropped the asynchronous wakeup interrupt from the driver changes (Peter, Konrad)
- Dropped the TX FIFO patch, not needed for HSIC (Konrad, Peter)
- Attached the GCC to the CX power domain, added required-opps (Konrad)
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (8):
      dt-bindings: pinctrl: qcom,tlmm-common: allow functions on the HSIC pins
      dt-bindings: clock: qcom,gcc-msm8974: allow a power domain
      clk: qcom: gcc-msm8974: attach the CX power domain
      phy: qcom-usb-hsic: do not run the sleep calibration clock
      phy: qcom-usb-hsic: engage HSIC mode from phy_calibrate()
      ARM: dts: qcom: msm8974: attach the CX power domain to the GCC
      ARM: dts: qcom: msm8974: add the HSIC USB controller
      ARM: dts: qcom: apq8074-dragonboard: enable the HSIC host

 .../bindings/clock/qcom,gcc-msm8974.yaml           |  5 ++
 .../bindings/pinctrl/qcom,msm8974-pinctrl.yaml     |  1 +
 .../bindings/pinctrl/qcom,tlmm-common.yaml         |  2 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           | 73 ++++++++++++++++++++++
 drivers/clk/qcom/gcc-msm8974.c                     |  1 +
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c           | 50 ++++++++-------
 7 files changed, 136 insertions(+), 23 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb-hsic-561bc9dfd757
prerequisite-change-id: 20260810-msm8974-usb3-8591395891b9:v2
prerequisite-patch-id: 8e31a3323407f373d791f26edccb7a0aa6c51628
prerequisite-patch-id: 1807719c4848d71abb053b86d40a910197275b07
prerequisite-patch-id: 109ff819c0c46ed02dac52641e7b9f4b254d09ed
prerequisite-patch-id: d039e6a5f6db49a6304f29b05879238863f2ec24
prerequisite-patch-id: 752f8e13ec3bd5b0904162e36ccbc1ba8e00a792
prerequisite-patch-id: 41e8b0c9018dd206e07463d9860ab4c4da50d9ba
prerequisite-patch-id: a285ba133088edb9611e52f439c73a615838f887
prerequisite-patch-id: 965d200e08c9d4d6d704fa11ae9f25a833520bdf
prerequisite-patch-id: 616f8448478b447b484001f4ef7397eb76f5069a
prerequisite-patch-id: 512a0579ebc256c5ded8eaa42b936b5ef049619d
prerequisite-patch-id: 6eac8d5e6d66ea0b60f15e7459b8431d60afb906
prerequisite-patch-id: 3a615f05bc12d88af30ef0a4a10c54df3fc64b93
prerequisite-patch-id: ff5c966887dc0934480bb729e2d730d3d57d020b
prerequisite-patch-id: 80439f9121f3cb7d269caa0d2f117f30599611a7
prerequisite-change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34:v2
prerequisite-patch-id: 59a206568e3fd534a3ab6fe170e282a44b3907cd
prerequisite-patch-id: 4fcf5b17fdd3dc62544c00116e959593b4764532
prerequisite-patch-id: 8b1ec789700e345f9e52d9e8c03ec8a3eaf7a11a
prerequisite-patch-id: 86cfc7da1076fce0adb7b80346a684364901269c

Best regards,
--  
With best wishes
Dmitry


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
