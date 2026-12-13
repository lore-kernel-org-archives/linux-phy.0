Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9FF606A331
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ELdalbMY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fQKRSIT52OB7YOa90TZzG65DbhQrfMHCEvI6Gcv+9KY=; b=ELdalbMY4g8UtwR1V96LOaPFFL
	owRzO1TE+fCrsuXfQN7tw1RiJE83twA3zY73eol/S8RKxn5FCU6+iQnSQ5CWd0E+QW9zKM5NKo9us
	zF4IjSUQE0M9Tm15yyHxZHJUnH0aAL7hHLBAQf3w49tsBuSoEcKvw+IsuVJLn3etUEVYReqhp4Oa7
	YzTFtkEIKibmEjY60uruWE91YPrnFMtBLlPNip5Mar8yUpvFqR1GnaNPxN2c01PSBE+GuVmQc1yYr
	zlItrPk2u91c4fsKo9U/1laeeHPi6UoGPpHqkmvLYjEjkJIE8PeZEnaYS+qPjNFHY0TShjqAvxrN0
	XJRHSFWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchht-00000004gzH-2brr;
	Sun, 13 Dec 2026 11:25:33 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhd-00000004gWb-49E2
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:20 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1301724f8f.1
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=fL8PllLcoBg6LtzrAPtkLNGJU86AMijaNDqPZlfz/hSW3IAn3ICCSVKjS0qPKWqVfK
         g97oY/XIjpb7VQj/uGD/VBLroWso5wnXyg0U/pw3ESA1XWyc1JAHoOuTdJzwcBSRww28
         NUjB8rK/omUsWhAfIbIOjgtzXhaa2U3d0rtS7+H5T32RKdTujtYRmfTkEBHWRNL6HGQS
         ZOUAiTcteHyAPCWyo6mjxj2O5ugYv5xLu5iKacrny8xfCDLWnH+cfYAQ+XrnY/6t5GhY
         H7xm5jDie9WONWaN/cZlGjkJWYa8lyk+XdfPMtLGCu9Fe1MbTvxNvs5tC7PheDm0Kh1f
         tIHg==
X-Forwarded-Encrypted: i=1; AL+hErFLZIeIsBr1wKoltwsbMc+9c5p9Y3TfXBpLQ+WoU3TD7wrEOT1bwLNUZodxKmmlni3HrXaevtPfsP8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGJUl7WrzcG5G27+sOUgCbvaejYLjfeJJxoUjjI6vn9WAU9/9lp
	SbiZNF7GOB4CorZL1LEFod1OqvqcwKxgmsmBHSZpJURstG8pXmqC4Lom
X-Gm-Gg: AZFdTZc/eWbhahAtK4+jfAHlV/JAolSE8Tzb0M2L/80CtY8FP+CYi1WKoKDLt1GdBIY
	R2eoF5YUprHqnj/aemCC9wHFDiz+1GISF+gmpWhIRjM+7ywzYyDQq9kJYl25XJzs1pnO07ma9MS
	JizJbLzok9orqhF/duu39wNRtlYdD/CUhFBaYRXMDYLxF6Jx0iyuMQVWYFOU0e/qQprO7Uvje3H
	f0YbnN0bMGs6E1OwTAaR492HMAHvWrDkGEf33CV4JzOYcCIwOO1qBTTMSFeRuSXrmsPF0pT3ngM
	XoRfmgzxj1hwYKc6Ql7NuqDqkaDXuUQL3yB3kRswny/JP7PgrYj4BpFEYAK4JILmcVGfuC3JLbR
	Q9/3rL5wOW+lszGHT1ZpdlLQ/I8vmQcrByMygL9QYB255yNNNh7PAwfer/fM46pU9fgVJqE4wA0
	b4j/FYO8hm2TNFlfd87bgcdYwhoCtTMCTluWTnUAes4wAvKCPDRxD1Vgn02afd6J0fhA77cIPf+
	wSyZIcIjyjviUUUamIt0LtAKsqTLaWfz0Hms2SP7KLi4CsOeVBRyE70eUR1N/WHFVRHZCvxYzrA
	a8VMefNHYHbSEtxJISbrD+v5oResughEYPBQoDUsQLEFmSZ/cqYIX0OknSbhQYMNujXwQkaCr39
	kA1BRZKl0NW4SvdIqs+VF7ajX
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032518_074843_9C6AAA0E 
X-CRM114-Status: GOOD (  10.67  )
X-Spam-Score: -1.0 (-)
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
