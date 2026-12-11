Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847AF606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JeuxMcoM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iICU8oh6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUb7oxn8;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kUXzWuyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LEor8+bRNSI9SEvPKMCbuZIl7G7tUNn7LZLWDqsx5dw=; b=JeuxMcoMgJZ8tvhwW8qirNsDg+
	/59rnc2jt8+jXm77piYCl2ziVvIY3YffzWX8uM8q52Eddl3RprRQVtYaNNHKXLF77aFEu4O7T6ktB
	KV5+PEctdnUSr8R+oqBi2BAoNaJaBFv+Q0wkFLKoIZEmOEM/Nn+VAstGd/w+jJ2b7etdErRfaq2ZY
	AM1XaL3+uQS1DG6HI8uc1PbYybxG1MMom35YysSqKIEEMeZTvOfBqiuLkBWpfXV9Hq5/eciTVh/bQ
	Jr8tb+OXhQ0kOdER2qVRR/46VeaXwkikbZRDszg6ZRXWEVjtsb3phDBoU+A8ZlrRYG4wbA0Hxo+zP
	YcthX4QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx6b-00000000G1z-0fFz;
	Fri, 11 Dec 2026 09:39:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx6Z-00000000G18-1M0l
	for linux-phy@bombadil.infradead.org;
	Fri, 11 Dec 2026 09:39:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=; b=iICU8oh6Ioj+igT7o5JzrsTxdG
	R6sUDtPoTOKA9g0lk5IB+TMsG8sb2szJqyJV6txdCA7o6XAZGrNocQV8N2xigd6dH+v6UaYE1TnHf
	83Rq8WLwBiEjTOnXJt2/ItbZzir3dWeVnYWw+kdCC+i457vM5bvQ/9v9oYII3M7Y8iLzEi5umrFxA
	eiQvu3ZinI49IfdMUM2OoR4UjTN+IsOrEid4Q8EGC1LkSseM/YYYtD5++THZ+0x9WVPIvkvFwYHzO
	F+81iSq9YCTnIx8WtXaQbs/G4k7E4kAZuYBpNCW9wKztwOEXHP3tyOEEuB3s8tIhYYSQJzUFdXDo4
	rvHkDiVw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx6S-00000002U6U-33ts
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 09:39:53 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pqsU904772
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=; b=DUb7oxn8V9OSxrBl
	vEXmDhtoXNzASFb9YmhjFXgjalckIjGexDGp50nfvPFQDmlTb+2Nee85DvA2K3sx
	YFrQg2ORsajTOfFWTrpPJ8HvvOMpFymTPpyCC7BIaLaaRxy22xVjMAqOlCmL8yPQ
	7m3VAru8bDkjwRJebeVv2BDDSbG3XxqIzdGug/4L368RU9F6faHWhFB6MZ4vahvc
	pcK4hGjJmzAcZ4Z42OIr9pTdqCKL9svasfLCrf4qWJlFu4NIEsv5yxshu0+KfmQ5
	qmI12G9z65s64UMhKsHZYdHRELQsHT+piwCZ6K9DB6qIMPs1DzVD2MsbezCyUkfp
	dVohNQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9ucj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:39:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so16440985a.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 01:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981982; x=1797586782; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=kUXzWuyd5zRHWdDhCq1mx1efyNdAYvqCv9whiqaBrwbVcJ2MjyZpipQ1eMFs3sz5X/
         2H1aDoboFz1zN075xO8TW/SGI3FsTCRmI3hpWbozhcjJRIcVDZBrbkxI5hfPIMcExNzu
         I0wvJf7FAxVJ/i9SHZy2ZBbDTFcv3KVcQNtrr7l3vGNSeM/LQkowrVIorhvaF/5xWJ8Z
         LnA0R93gWRUmYN4/FoRnoU0Wz9GT6adAn0APUaW9pat4P1k/1bn7sZeZgBMouI0xiF4D
         Qlg7ngVfCyaBswAgIqs1652q4FM1/dxsmzirjue9jdBlA8w8s0fpe+k++BixcxPhw3uf
         wuvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981982; x=1797586782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PZ1Z3n06YW+lUmBDQxzKJ6pz1wO8LcG1MZqfnMgAL8=;
        b=BQVW/ckvGGLeYrKlzNMK2v8XhlAobtiBK5q0qjIkBe2vqtOlTXHGnjePNG37VFMsAS
         pGVgwxyub9AclKIElXb0WLbSYt+kS9HDAqWfjxLfXYTD4enjf37N9x3YNbBQQg7rbMwy
         GJbY2e9rCMQLw0L1v3VaklAvpIo/OKB52ldIELozRsKYQgS8i+QHKOpk3U9ZdXKhzgez
         EAdpWOO26O0HmekquNM9CwTCEV2wm2+N75Tb7YbNNubOFia8IWtsZwTvzDgGknWgsMqj
         /UdOCEq5SKfiJpP6c9cZXkFH3i27gwVlQj39GbOq1a0zR6uzlwLrufRrwVH5w9zEznRE
         lSxA==
X-Forwarded-Encrypted: i=1; AL+hErEKv/5lREZky9cxozaIFGGPQ845s7CmeCya23re15rVeH5GaYYtGuIp6XEuvVQ0puST0TbHls4Qk/0=@lists.infradead.org
X-Gm-Message-State: APuU4Z9P+/WuxuwDj7hY2DH8oWd/DjJzVAbrwcxaxEZeiF57ch4TN066
	fCYK1aNhnKROFl2XRjzzdvUN9NlHM8bpH83UEAIwlePL/1abZH13mfOmmJerYDsDWNyjYPfEWLR
	8PuVeHxgYF1LaxyCdDbaPDv6ErkH8WsSafPlnwc98UT1QWwrBA8yrZASjuK5PU/BMYJBA
X-Gm-Gg: AZFdTZcIJrMiUgvsTekRmFsSS0HsM1sI/lalNhTPxXVX5KIzB7bwdMSUFdRfXVg7hUp
	c0oS7JRJITx7KEwOj8EK4sYF3Wu41E5NpHTSMskvi8HPhmheHGK4Kuu07RzQfe1vo962xXUMdd5
	krknsYeSrz4ZsksjHaSbabl4XiyQgbxtlyizcYozRzJMQ2WeXadDUrkw5zopfSxPSdyirBK5r+c
	oO2Mp1FxgBiB6a1RUXkww2NngWLDxTRZ1YvcEtgkIOA5283276NMryCwPcYVxuZwQCZ92Xzn0C8
	6H9Zv4seTqUnIhqL0foUVsK4svOZEydMUZpkvOpx2dYJa0ToFcaTGTILnzsG2PXJ2OCAwq2a7Io
	hQtgcyST4YVZJED17HEytu2KcNp74r8d9fs+BSdSDPRhqTHHibs5m637+RvqEWy9V/pwftjk=
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275552185a.4.1796981982239;
        Fri, 11 Dec 2026 01:39:42 -0800 (PST)
X-Received: by 2002:a05:620a:3992:b0:949:821d:98 with SMTP id af79cd13be357-94ae6de007bmr275549985a.4.1796981981767;
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm61336766b.13.2026.12.11.01.39.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:41 -0800 (PST)
Message-ID: <c12afc63-f3ca-49d5-af9a-1002904512f9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX/iPFh1sufo8B
 zcZkO9SdQ35My5N6Ye+t9JDlq7DKVpbd3uP4PsfemuceOIhbPAGcPm28tZvA8bT1eOAbIhqTqUM
 1uVgX+J+lkx80T1+0m7BShnO2Ze4OW8=
X-Proofpoint-GUID: xFw_Qr7fjjGB2luHSpZ405rmE8d_2DBt
X-Proofpoint-ORIG-GUID: xFw_Qr7fjjGB2luHSpZ405rmE8d_2DBt
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bc4de cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=YkjW1BJgwhKH7OCeRfUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX5dfFwx80zGNq
 +AwNz+pXBiNLi6zttgWf4gFDK84BWhGhxSa6mikxS2ev2saTP94cqvSeYw/wQm5t+Wz/YafS0LB
 45hrLmHR1NK6QQFJqYw4BRp6n4tL3+fQQJINYWqtLuItZC7G/CvHrM7sTqb2EVYdYdn6FaKB/r9
 Bhsi2Xwwuh02hzCDoErEZtfIYiPh45ggXcn+81VnsxwZwjnJhweBskZ9Mw8UuakvcoEcx0i/Ve9
 7buWGUCg5TuFensxfb61HCNJsEBAdS9kpVr9aFrXQP6IcJ15UWp9x5T3lusYhwrS2o5n8eszAVd
 n48IVv1NoUZbRYIc4nlXUuLVf28rSLUfOy+6z1FoKDd80bdD9dXP0AlZGk3AIX5ULv8U5F1rJlN
 BCItjSZLC89ZU9ykJlN8yqxjdzvbMBJWB96mJpofIbAO+MXY4vzJho3CEZ3w8vBIX0j7UEeC7Rt
 tYZI/YBgNr7TaxAdq0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_093951_506402_5C7CBCDB 
X-CRM114-Status: GOOD (  11.81  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:

[...]

> +static int qusb_phy_notify_charger(struct qusb2_phy *qphy,
> +					enum power_supply_usb_type charger_type)
> +{
> +	union power_supply_propval pval = {0};
> +
> +	if (!qphy->usb_psy) {
> +		qphy->usb_psy = power_supply_get_by_name("pm4125-charger");

Huge "no", this must be conveyed through DT by a phandle reference

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
