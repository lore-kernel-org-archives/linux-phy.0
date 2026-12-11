Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C568606A330
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 09:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+4t+wkW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ly491hvJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gy2oRzOL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KefQ9ZocizJugNwzXEGlIMtJdBLIPJG5fkEdOPw95Z0=; b=3+4t+wkWv53xcibdugSAuMqefu
	s6VVmIP7+LgJdPcm1uOh47YjUH7xHv1d+iOO+SC4/oIuuGQJMV7ax6XRgeaizFESsRol6wFEIXN1N
	ucl+4zUuAXyYrh/kak5qe4sF3pzFVY2Ii7MDmTHICKX061D/Zr1BUNs41LSRJb1uDZ7a6BROVFG/2
	vM0UJfkhaI4KO8h2j5o3pGKKudDe76KyScZrZesFrVRw6dCHUekwnnIBefsI90Dd+PbpZIt2UeOyv
	xfSmIbTbj98RDutJVvfj9MK+3UaZeEQrPiFP5Kg9/Yr2qCpboqbvJ9oK8cMPqCuG5vLMsI/eaQyG9
	kUjNjK6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx6Z-00000000G1A-0ICT;
	Fri, 11 Dec 2026 09:39:55 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx5v-00000000FyB-2fhM
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 09:39:54 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUKR2956602
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=; b=Ly491hvJeO/0rcOt
	K0GM22XlFyaGoCgZ9/H68P7Y/CYz+Ys8MWwFYQfaKvMwmVnZELucbeSBr5kFlcdE
	HocaV3SDgXCOinu3BjhWr4FE7qz+K2dCO+b5wrons4yN3gQriHa+4dxctboMLq3h
	Gd+rHF1tqIx0U4ycJjpz2IhFMFw4ODlyaiLzbrNOo9W26LzN25o+We7hWBDmptJm
	Xj/qN//HeUZpHQyv8W71RKV4GvfYjXJDiUPhhL0kQ4Ix/ORSSbxlEyhlO15FNg8T
	axWyVW4s5BJ6RWAFtvF0vR2lzv6TJAJsfcwqqEU+HKuHjlEAFGBflXrh096c/BJX
	xSrWJQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2dfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 09:39:14 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a09fdso776766d6.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 01:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981954; x=1797586754; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=Gy2oRzOL4tjByGnrIkpHvZnbOCnh1TjWIUL6aJeaXTZIxvBqYah6EW7fXgPXIHF8Vh
         pn4YdKeChgo5luPPv7A0r9Oc2mje0Nzwu7x+Jt6ryF0eVpkihzk2GrJAlxoduGl0BP2p
         C6D7PeEbqXz6RSz+gfzuVwVm/G7l5Fyy18f4wFN9/UwnVN6KsWcxB6+A5oOB3A3EEkF8
         uSC4SToZV5k+Stsk4u9a+h0r4Q61dp73ueXBJl45Yi6UUNKRIA5b82uu2PzuhRJd6NR9
         O+uLxiM6mCgNMW8hzuZKe4FMFJrsmqREpRYdcBG1vuqya//JnF6SdiHZrBWJjnUySzUN
         yfBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981954; x=1797586754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=Gk6t4jOPi3lFi53zBLFmus/2GSOMj6SR83n1bSkxllMFqwsYfjmZpP30rEv3NXwVqA
         laSfWKd9odC/WQZZfWD65TyvFl9Pdat1l9CfiqqTmNfoTNmj6bTFyhf9r85c9H4KbsZ7
         oXt4gsPFy+czyWuw0Cs1Btaie/KjwdMFHJDCOKlyzjV7EG2vSRNX2xtsulWH3e8bWrw9
         vmG3YmtV2C/AKE3JxvhdfkAXqngfAuONsl5CcNw6FcweqjalV35piZrufjwekB2DYKhG
         NvgfEZd3hIeJjGgks7CJeAEtzxdfCmORogu0xuGHu0xAjWcdi+PFpw1no9Se3Rv8Zp45
         M1pA==
X-Forwarded-Encrypted: i=1; AL+hErHM2r1RRNi6HWtbzMV7+8ol805FNp/PSbZSORoxaVqWg/vwfPjPw7Ing2pinIr+jaDwmYswYROdvjc=@lists.infradead.org
X-Gm-Message-State: APuU4Z/Ki03HH3zOyrQI57fj3COgJo7yhL5Q6JD9uPPAchzD+35rugXo
	BqjswAE0Ui6NQ/L8c5uZeQlCIsVsSz1Lzw17VVP6DyV7xY+S/ARupHbmKrRwbgULQtKUv0KBXLF
	vPuaAzwdjy5Ktqzbnlqcf5YeBSniNONuNXAtr9hB75wRIE8puKoIpJVVV5NlP78S76gaZj/HaCV
	J5
X-Gm-Gg: AZFdTZccizTpCgyYYLQdUTlQKi+hBuMY7yk5rLrEOqdiMxMW5gWwuN9MmL21vOx1YBD
	pS8bjNL1Z0EHqDqkjE4sY2k0Evy5hoynjhkPA5JD4/sqfZjLhPBLYGF7SeT1nBz6ZGt2qyc9drT
	T6accHAuriueO4tuFfXev7csijmyvnwvvzNk4bv97Cz74h82RA8LyiXSCHEyITfReyiPzFQWyTw
	I7Pdx6CfPotcWr1a2QPgexQNnKNQ6zyYFEL5QyXRCFG9QYJBn+t+Hc8fQ323VagTTol086WuI7L
	hBUWGDbYo2iLxyL9xunVxKIMaC9tW/Stozhq4N31RTyLkKvMdWnw19d51gL9yMayWBPdwsGj/E3
	ES0OcvXtGLnpejBQrozj2Uy0KIemuHRIZR4HJAnL5K7mAPSON6C9Qwe0QPohtK6jIYWyyLtI=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698606d6.5.1796981953688;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698156d6.5.1796981953044;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm61428666b.23.2026.12.11.01.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:12 -0800 (PST)
Message-ID: <eb3c532e-5bf9-4ffb-8e5d-23851d99634d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:09 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX1XY28YR6RtN1
 jm2Z6rAM92shqnjhOcjbVhWKJCSvikBpeTADYNdQo2uokHWB0oGtRk6R19AZIHUUa6CZtrWAzaW
 CJ6o4SL7ibdfJnRQNCRaM1uoyItcC+UMnRcQS/+HKqNoncuurS5KybJEt2gb/QzS3N1sDu0sLg5
 s1doKYxjuSmJjVxgqFLZq4yvIYV31q/gmqJ1ubtQWzvBjHLJxtPqI37kKftcv4ExHe2nrw6VTq+
 cSCxatHZlfd6SrD7/ZL2gY2oZ4WFfyhZnLNEAm5G/sgz4HKynYK2XXkoiSo4byhGL2NbhVKcQ+z
 CVlWUSVyTHYrc0iSVEmTwIFazjTRCEhw3pu2kpPHEuUTayn0RlBpS/+voySxhgT2SY217i5Qxx6
 fNEOeDEomD7e4MUONkbYvNdBPLKDcB2eUfZWtISym5IJaBIK7prs1WW3N0zefxZsWk4Luj2Twj8
 iy/xCxoEa4K7kcDUKtg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bc4c2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=0lLEtS3XOcGf69DSImgA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: RnVMNgcZ2m-0R_k-sOvZK3MhhWOupHHa
X-Proofpoint-GUID: RnVMNgcZ2m-0R_k-sOvZK3MhhWOupHHa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX3NK/Sf2PmuYs
 Sx73jvhvpNgnXM/BSgx54W9uo3ejw83WkDgir17p+OKbKyuy/CaQAFnVzjLW7tbffOF88bGS12X
 ikozcgVjrlKPPdKylsQw5vRot+WRN8E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_013915_801474_5A48EFF5 
X-CRM114-Status: GOOD (  20.27  )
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
> 
> a) Refactor phy enable/disable calls to control regulators and clocks.

This should be a separate commit

[...]

> +/*
> + * Different circuit blocks are enabled on DP and DM lines as part
> + * of different phases of charger detection. Then the state of
> + * DP and DM lines are monitored to identify different type of
> + * chargers.
> + * These circuit blocks can be enabled with the configuration of
> + * the QUICKCHARGE1 and QUICKCHARGE2 registers and the DP/DM lines
> + * can be monitored with the status of the INTR_STATUS register.
> + */
> +static void qusb_phy_chg_det_enable_seq(struct qusb2_phy *qphy, int state)
> +{
> +	dev_dbg(&qphy->phy->dev, "chg_det_enable_seq: state=%d base: %pK\n", state, qphy->base);
> +
> +	writel_relaxed(0x23, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x35, qphy->base + QUSB2PHY_PORT_UTMI_CTRL1);
> +	writel_relaxed(0xC0, qphy->base + QUSB2PHY_PORT_UTMI_CTRL2);
> +	writel_relaxed(0x05, qphy->base + QUSB2PHY_PLL_AUTOPGM_CTL1);
> +	writel_relaxed(0x22, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x17, qphy->base + QUSB2PHY_PLL_PWR_CTRL);

Please use lowercase hex and decode the fields of
non-electrical-tuning registers

[...]


> +/*
> + * qusb2_phy_enable_phy - power up regulators and enable clocks for the PHY.

Isn't this just manual runtime pm?

[...]


> +/*
> + * qusb2_phy_forward_role - forward a USB role to the controller.
> + *
> + * Only called after charger detection confirms the port is SDP or CDP, so
> + * the controller knows it should operate in device mode.
> + */
> +static void qusb2_phy_forward_role(struct qusb2_phy *qphy, enum usb_role role)
> +{
> +	if (!qphy->controller_role_sw)
> +		return;
> +
> +	dev_dbg(&qphy->phy->dev, "forwarding role %s to controller\n",
> +		usb_role_string(role));
> +
> +	usb_role_switch_set_role(qphy->controller_role_sw, role);
> +}

[...]


> +static void qusb_phy_port_state_work(struct work_struct *w)
> +{
> +	struct qusb2_phy *qphy = container_of(w, struct qusb2_phy,
> +							port_det_w.work);

Odd line wrapping

[...]

> +		status = qusb_phy_chg_det_status(qphy, STATE_SECONDARY);
> +		if (status) {
> +			dev_dbg(&qphy->phy->dev, "charger detected: DCP (dedicated charging port)\n");

Some of these messages are overly verbose, like expanding the TLA

> +			qusb_phy_notify_charger(qphy,
> +						POWER_SUPPLY_USB_TYPE_DCP);

Again, odd wrapping

[...]

> +	switch (role) {
> +	case USB_ROLE_DEVICE:
> +		/*
> +		 * VBUS is active; start charger detection.  The state machine
> +		 * will forward USB_ROLE_DEVICE controller only for SDP/CDP.
> +		 */
> +		qphy->vbus_active = 1;
> +		qphy->id_state = 1;
> +		qphy->port_state = PORT_UNKNOWN;
> +		queue_delayed_work(system_freezable_wq, &qphy->port_det_w, 0);
> +		break;
> +	case USB_ROLE_HOST:
> +		qphy->id_state = 0;
> +		qphy->vbus_active = 0;

Please keep the assignment order the same between different branches
to make it easier to reason about

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
