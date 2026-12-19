Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE24606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evMqB6AD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEWOrwCD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=jy9qKpfu18Le5twIDOyJws1PpttgbH2vvTGMbioQ9lo=; b=evMqB6ADU+znbuH1VbuXkz7av4
	q9q7eqVMEuFjsodGLYTY5Il2+9jFsDNiif99BU76qtGFAuAYKVNZrzSpQsqNVTM3A979l22WfziDK
	9X03pQTZ6hBcCFPQivHg+GqoZ0+yMqKgzdEgDpxUUtZUdOnwb0kAL/KZT9mMt9tuobLEYvYEBMz1S
	srLFNhjiR6Dt6+LpvCsO+sXvHebeLUJFdc24hW7kxgSWrvzdtdc/7H8WAbPfctbxLDB0RFn1K0ykE
	Z82oslj+xNilCkMUXCaIMDOSH+HtCgy6EJfC7gFbV7Q4EarIf7giknRbLyIvIoRXl7darIDH6N+0b
	+hin1OmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenps-00000004Clj-26pJ;
	Sat, 19 Dec 2026 06:22:28 +0000
Received: from mail-pg1-x545.google.com ([2607:f8b0:4864:20::545])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenoz-00000004CRE-1WqN
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:38 +0000
Received: by mail-pg1-x545.google.com with SMTP id 41be03b00d2f7-ce3ca4adf02so1456113a12.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 22:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661291; x=1798266091; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=HEWOrwCDGsXIpwvwaCgh+x21O/dtW/cLX3O4bJCp3yD/8KxsvVvhARO2toycS2AMlw
         1YEE9EUPtB8lK7pCQycQBvvKV/FGurX9aixYKlGewxtMnFIMHLkEydjlmvK90+E0zYUR
         tSRosbbRh16HIiUKvreBtcueXheDAFh8lnk7UcQIPnX5rgOrFAua7LsEDFhhf2CicBpL
         JPkeToSlLovz2PINL8byRv8+pTen2WaA1nAPpSrQapAvhkZCmEDhZUq9JcxBJ0NnmhVJ
         tPIqtfTq8tOFg7SKzkedZCHtRAQDpIuZkH93kHPbSArlQGWaUaAjqmGKySE+/6PcNvKA
         Wc9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661291; x=1798266091;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r0FuCtVYTw0rr6RhSGz3w4AZ/9DpzXMhABZULCW+PX4=;
        b=M1NLPDLFerqL3rWjp2SbIO0a6b5UWrmBSgWcPy+RIafz6eji4Gzj2dr2n9GRxLBOfM
         MdJy3UOF/C9xI+N5+iT0uQ0imY5WMucYT/X3JP1imIrQiN+3uW8saYm6697PvmyUptiJ
         gveIDdHRT4FwgoM7q+oyrafOMJ/phj/g09euNtt45nKHVpZP8oIFfVNJh4X+JXkuq33K
         cPts17F2vqg7kSSd2A4p2wo6GbzTMSYyTk9viyRQPEhD25A/HAVYROJPEWuZrDiy2Fog
         rB68eU1ES/fvHFBAbmerHXqwZrVPW/u/jCEsUt59DV3cL/P9QeBpD3I8PKqlxg2vdDE2
         g6Fw==
X-Forwarded-Encrypted: i=1; AL+hErGuhQ6Oc/4YHElcIOFWvnRIz8OTvhOywOji30nyUfUfnbLZ0PedXGu95eTRVq5RmKTS8ExAdrchQjo=@lists.infradead.org
X-Gm-Message-State: AB4q+uF5JaH9b3gP3aZVzMCPBzjlpWtxubyptXJuDI6L/tuh1kxxDayf
	yN42Ca5B+dadRRUQgb6ePx5iDKhrgzp9TZ0im1P8vDvF+VBty/z5oE552UZkhlORi0iS4PfRwcq
	08t/09bie2B/6DJhRjw==
X-Received: from pgjg19.prod.google.com ([2002:a05:6a02:8153:b0:ce1:69f9:cfae])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328e:b0:423:ca4:23c1 with SMTP id adf61e73a8af0-42cb6baf0abmr819144637.39.1797661290556;
 Fri, 18 Dec 2026 22:21:30 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:21 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1226; i=rdbabiera@google.com;
 h=from:subject; bh=NNXzPyQIHz3pCcqqLbh/8SuiGCX5It1dGu6MPdaFUVI=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJ/Li7atbvoy6wQnej/9hvO/2m7wpS6+MdTbpb7p
 xcxSKl7dJSyMIhxMciKKbJwl1ySPhW+14HDqngBzBxWJpAhDFycAjCR4+8ZGfq+xNd3KXJkBvi/
 b6lxLqxvfP/k6vrtQnPOy+yesW1iZDfDX4meW09UIrJ3bm+0EnS+V/pq8teQ4yoOT9ZPmPkz6pP nBU4A
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-14-rdbabiera@google.com>
Subject: [PATCH 5/7] usb: dwc3: gadget: Serialize SUSPHY in exit against the
 soft connect
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222133_454260_6B2F59D7 
X-CRM114-Status: UNSURE (   8.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

dwc3_gadget_exit() can set SUSPHY while a concurrent pullup is in the
middle of the soft reset in dwc3_gadget_soft_connect(). A glue that
keeps the usb3 phy out of suspend for the reset then sees it suspend
mid-sequence. On Google Tensor, the next phy register access causes a
fabric timeout.

Take dwc->connect_mutex around the SUSPHY update in dwc3_gadget_exit(),
as the soft connect paths already hold it.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8..c902e759ab5b 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -5017,7 +5017,12 @@ void dwc3_gadget_exit(struct dwc3 *dwc)
 		return;
 
 	cancel_work_sync(&dwc->err_recovery_work);
+
+	/* Don't set SUSPHY while a concurrent pullup is in soft reset */
+	mutex_lock(&dwc->connect_mutex);
 	dwc3_enable_susphy(dwc, true);
+	mutex_unlock(&dwc->connect_mutex);
+
 	usb_del_gadget(dwc->gadget);
 	dwc3_gadget_free_endpoints(dwc);
 	usb_put_gadget(dwc->gadget);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
