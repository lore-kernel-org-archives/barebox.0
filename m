Delivery-date: Mon, 07 Dec 2026 09:57:32 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaUXM-007Eyc-0U
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 09:57:32 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 623D5201774
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 09:57:31 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eFzzWdzE;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TOhEJwKP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796633851;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=lgjMphJefdS8y1SACCF8ovvWV9b+gXc/EwXVzm/rtrc=;
	b=L1xOLWjmnuLoKi3yWC5Izy/8qhPgVu35m0D5QQOWJgEoEyVu08Z/Ct0FmHQIMO2YQ7k8J4
	zo2e+O2nxyOv5G1aDSRH8RfOpHr27Yxnik22k/nvtISgq+U2oloxHqJjq5e5EcZ81Sr9fU
	GsTbGNnyabKl4LrUYWD5jk8WUcp5As5A+Yyjtgbca05enRob5FDbSpiqb5A4n1SjL5dZyQ
	9lPpk07SOrGFYQ020BCLP7/5jXGJ1HGPUZRgmj8zYewbuLtHOco6Pg4KXK2wIlBtyWdNbD
	V6KORG+ND8E3Or9RoEh4BaXyYV0rdKg6GR78qBt1Dpbo7+aWiNc5D2Rh0t1A4g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796633851; a=rsa-sha256;
	cv=none;
	b=bta9aZ96JFiu1yBgnwp7cBEj1fCtSfYdb6khzIjOFO96ebNtO648HPoZLbf55CPkEElHZr
	Jc5s+9LNJU6x8wgnb57M2USY35l7j8axPMLrWHfxFckHqWfksEC7yG/pIFOuCzdfeu8B6l
	g7wo8aVtlNm0OskJJ4VIttkMKK5mIXmQmlnol8nlgRUHE/JlDMuDBitEy3Nk/9/S/c3OEz
	AL5w+kbK/1FQPAhExpvvHULv4jCftWdsHublPdoK+KzN0gYCCBhTeEYJpvDfnV0vRzxp/X
	8txnn0ERK3T4c/HsjABgIpqHPSdjL9Yk3LJCLIYahtSOT83aaS8AlcSx7WPzbQ==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=eFzzWdzE;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TOhEJwKP;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lgjMphJefdS8y1SACCF8ovvWV9b+gXc/EwXVzm/rtrc=; b=eFzzWdzEIo3NbT
	dNfAl/UNHtjbp0oH7rDYRcQD5sLIL0Ur/eZsP/rS7e9LIjVIkGOk5znAtPr6PTWXCAVoYIMPLhfaw
	5YafThESkxWbXcFfu99SqsZOPD08mDWEOFa00tuADApZYqUqSBZGWz2WFdI2+3b174IVArZ/KpBm1
	9qwmqJXGnfe6SqWWrpjiX8DAM57XUUH5JC9vF+PSURTAPsh64ptgw0X98j3NFIcSxh8EdHsKyC6d6
	4NzElzz8FPfVJEI28ODGSMLTNUeY5K8YWxMtPM6x8HVuU866YO7A8E8B6sty2+Eio5Azpw8HET0x6
	GbdCUSHWCrL46RofjS+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT9-00000004zPr-3sWK;
	Mon, 07 Dec 2026 08:53:11 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUT3-00000004zNd-2nh3
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 08:53:07 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2054341f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 00:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633584; x=1797238384; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgjMphJefdS8y1SACCF8ovvWV9b+gXc/EwXVzm/rtrc=;
        b=TOhEJwKPEIyqUM1FOJKUGhyUZHhMkwuu7PXF9GnDZ0qcNZFRbxBq+OZSdPFXY8krSE
         MI09z6WP5Lticq81rZ0U5VwFnKKmI3p8N1FMu7T5qjWZWyzizbadI9MGQO+6iPJNt2Iy
         gamLXBgc4uoLBqsmtZwmrKzW1f+QmCDm15as9BzB4L9fCZhlfZNo2+R6aPvAIEtctngj
         RGm8vJBz89wJMkaJ/HmheGzcEw0D5VTogCIq+F/GEm725jzyN32jVK2AG8+zU8gAdQ4p
         dQwmjzuwJO7v02DrfRnZ9QxcFCBY2DL8oOFRAKpopsPiEaXVJDV21WjgXxDMy0GdfqKu
         AUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633584; x=1797238384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lgjMphJefdS8y1SACCF8ovvWV9b+gXc/EwXVzm/rtrc=;
        b=gKwUTRPZUWDQr7vJXaIBgHuJa+zImBeSF7BD+MlyOL3XvLm8HP4yXn6zBLP2DbrV/u
         rmAnSPqKhSftY1sFPNRbnD5FA4q+niZH/JIYNVvCwqztrjKn93WpENCv3WE52bWdQuMz
         10ToRN79r3PTwsGfIunpAwxqohLCxhVMwHC5psie8PUcfyi0g5x+J2pLyDvzU73xwzcE
         Sh+sSG/aRZzBh+Wm6SM7jdTayaI7S66B24olfX4zhfUcQARX+e1aUgETjTCyo73KFAnN
         k4lqqU6bgpdSgEplIoS46tEuFUqWxlpIsNsGVXhZwy+xC7P1Le5ukwnr0oQW6mBGwRiC
         3KiA==
X-Gm-Message-State: AB4q+uH4GT/Kpr8YXEcW+aic6CPVOqw9JdWi1nMivOrzAHOlGZt+vCZw
	QOkIF6+cFu9oWHTcgQmXTcKU7LVWO8bSgAFhjYu8//V/SpwadPw/UsiKruVR6leAuCs=
X-Gm-Gg: AZFdTZdTdcX8HCpOodymjkNSGOR0fm/n6s8+JHh6B1JqizgUsmMZqR3+fWYgfO1x8EF
	016kOcJ5UJp/49ayvabPZUdDkcFIDI1ImfD3xyTNWE/c5axy+VoBdka5NYvmP16fph2cTAPdShA
	NiGPjF051d6VfNqkFamwKT0bToLMHicr1L0s6xmL4V/dZbB4/QcU9AhMR9+nep7HQ9SBaxggLAF
	LY/CuHQEd+g3B0LRPhW9hel88zL5oOOtbMYBsB7TrJSJL5SJmyLtK5CyRGVoIuSTwYgwGpe3jx7
	1pu86fsY2WTqbmbXwniEGNVloJHq8pK8cNm5ve+BOlTnWgaNqpmiIJWircAlsx1O2lPeW+rQgCo
	KuWVOPm2i1oOTL0KnhVqmmLhzTu4M48lkuzIXecRffDSXUPTOkJFb5ZJZ0/tIczL1rwYBShxcTP
	+0HIN0iFxb0Ayg/ST6EpMH72hHdu5LZcp/AkGPN9oY68II/cXmb8huuADfqnP0Z3wK2Q/xIqPDw
	ALOlh9gGPX6Z2Rh5QGcAQC3gNkcPJ2s6fLQ9aAv/LY6Wbo4d5RABg6aQygU95f21ZSktaqtQew5
	TiGq0WwsMzR9wWCHNhewAl1TrysVPZjlYhGYnlI=
X-Received: by 2002:a05:6000:454f:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4d1e2b07840mr14578977f8f.1.1796633583873;
        Mon, 07 Dec 2026 00:53:03 -0800 (PST)
Received: from shc.sknt.ru ([188.243.23.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm23291931f8f.3.2026.12.07.00.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:53:03 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 2/4] usb: ohci: register the host only after the registers are mapped
Date: Mon,  7 Dec 2026 11:52:54 +0300
Message-ID: <20261207085256.653218-2-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207085256.653218-1-eagle.alexander923@gmail.com>
References: <20261207085256.653218-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_005306_578293_C9A79377 
X-CRM114-Status: GOOD (  12.24  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  ohci_probe() calls usb_register_host() before it requests
   the memory resource and fills in ohci->regs. usb_register_host() also installs
    usb_hw_detect() as the device detect callback, so the host can [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42d listed in]
                             [list.dnswl.org]
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	ARC_NA(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	TO_DN_SOME(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	MIME_TRACE(0.00)[0:+];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	FORGED_SENDER_MAILLIST(0.00)[];
	RECEIVED_SPAMHAUS_PBL(0.00)[188.243.23.53:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	TAGGED_RCPT(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42d:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 623D5201774
X-Rspamd-Server: mx1
X-Stat-Signature: 3gx7jj995f7ptiqs1aktxuhi1oe33ec9

ohci_probe() calls usb_register_host() before it requests the memory
resource and fills in ohci->regs. usb_register_host() also installs
usb_hw_detect() as the device detect callback, so the host can be
detected from that moment on. If dev_request_mem_resource() then fails,
probe returns an error while the host stays on usb_host_list with
regs == NULL, and the next `detect` or `usb` command hands it to
ohci_init() -> hc_reset(), which dereferences the NULL regs.

Move the registration to the very end of the probe and return its
result, so a host the driver failed to set up is never visible to
usb_host_list.

Fixes: 6a245790002c ("initial ohci support")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 drivers/usb/host/ohci-hcd.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/usb/host/ohci-hcd.c b/drivers/usb/host/ohci-hcd.c
index bf6733da4c..cf551b3265 100644
--- a/drivers/usb/host/ohci-hcd.c
+++ b/drivers/usb/host/ohci-hcd.c
@@ -1829,14 +1829,12 @@ static int ohci_probe(struct device *dev)
 	if (!ohci->ohci_dev)
 		return -ENOMEM;
 
-	usb_register_host(host);
-
 	iores = dev_request_mem_resource(dev, 0);
 	if (IS_ERR(iores))
 		return PTR_ERR(iores);
 	ohci->regs = IOMEM(iores->start);
 
-	return 0;
+	return usb_register_host(host);
 }
 
 static struct driver ohci_driver = {
-- 
2.56.1



